# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

PAGI::Simple is an Express/Sinatra-style micro web framework built on PAGI (Perl Asynchronous Gateway Interface). It requires Perl 5.32+ and uses `Future::AsyncAwait` for async/await syntax.

## Common Commands

### Running Applications
```bash
pagi-server examples/simple-01-hello/app.pl --port 5000
```

### Running Tests
```bash
# Run a single test
perl -Ilib t/simple/01-context.t

# Run all tests in a directory
prove -l t/simple/

# Run all tests
prove -l t/
```

### Installing Dependencies
```bash
cpanm --installdeps .
```

### Building for CPAN (requires Dist::Zilla)
```bash
dzil build
dzil test
```

## Architecture

### Core Request Flow

1. **PAGI::Simple** (`lib/PAGI/Simple.pm`) - Main application class. Configures routes, middleware, services, and generates the PAGI app via `to_app()`.

2. **PAGI::Simple::Router** - Matches incoming requests to routes. Supports path parameters (`:id`), wildcards (`*path`), and named routes.

3. **PAGI::Simple::Context** - Central request object passed to all handlers. Provides the primary API for reading request data and sending responses.

4. **PAGI::Simple::Request** - Request abstraction with methods for headers, params, body parsing, and uploads.

### Handler Pattern

Controllers extend `PAGI::Simple::Handler`:
```perl
package MyApp::Users;
use parent 'PAGI::Simple::Handler';

sub routes ($class, $app, $r) {
    $r->get('/' => '#index');
    $r->get('/:id' => '#show');
}

async sub index ($self, $c) {
    $c->json({ users => [] });
}
```

Mount handlers: `$app->mount('/users' => 'MyApp::Users')`

### Service Container

Three scopes in `PAGI::Simple::Service::`:
- **Factory** - New instance per access
- **PerRequest** - Cached within single request
- **PerApp** - Singleton for entire application

Services auto-discovered from `${namespace}::Service::*` or registered manually.

### Template System

Uses `Template::EmbeddedPerl` (ERB-like syntax). Key features:
- Layouts with `extends()` / `content()`
- Partials via `include()`
- HTMX helpers in `PAGI::Simple::View::Helpers::Htmx`

### Real-Time Features

- **WebSocket** - `$app->websocket($path, $handler)`
- **SSE** - `$app->sse($path, $handler)`
- **PubSub** - In-memory pub/sub via `PAGI::Simple::PubSub` (per-process singleton)

### Middleware

```perl
# Global middleware
$app->middleware(auth => async sub ($c, $next) {
    # check auth
    await $next->();
});

# Per-route middleware
$app->get('/admin' => [qw(auth)] => $handler);
```

## Key Context Methods

```perl
# Request data
$c->path, $c->method
await $c->param('name')       # unified: path -> query -> body
$c->path_params               # only path parameters
$c->req->query_param('name')  # only query string
await $c->req->body_params    # only POST body

# Response
await $c->text($body)
await $c->json($data)
await $c->html($html)
await $c->render('template', %vars)
await $c->redirect($url)

# Streaming
await $c->stream(async sub ($writer) { ... })
await $c->send_file($path)

# HTMX helpers
$c->hx_trigger('event')
$c->hx_redirect($url)
```

## Testing Conventions

Tests use `Test2::V0`. Pattern for integration tests:
```perl
use Test2::V0;
use PAGI::Simple;

my $app = PAGI::Simple->new;
$app->get('/' => sub ($c) { $c->text('ok') });

# Tests simulate PAGI scope/receive/send callbacks
```

## Examples Reference

The `examples/` directory contains 22 working applications demonstrating features. Key ones:
- `simple-01-hello/` - Basic routing
- `simple-03-websocket/` - WebSocket with pub/sub
- `simple-15-views/` - Template rendering
- `simple-32-todo/` - Full CRUD app with HTMX

## Code Style

- Uses Perl 5.36+ features: signatures, postfix deref
- All async handlers use `async sub` with `await`
- Experimental signatures enabled throughout
