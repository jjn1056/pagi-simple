# PAGI::Simple

Express/Sinatra-style micro-framework built on [PAGI](https://github.com/jjn1056/PAGI) (Perl Asynchronous Gateway Interface).

## Features

- **Routing** - Path parameters, HTTP method matching, named routes
- **Middleware** - Before/after hooks, per-route and global
- **Request/Response** - Full abstractions with streaming support
- **Views** - Template::EmbeddedPerl with layouts, partials, helpers
- **WebSocket** - Full bidirectional support with context
- **SSE** - Server-Sent Events streaming
- **Services** - PerApp, PerRequest, and Factory patterns
- **PubSub** - In-memory pub/sub for real-time messaging
- **Forms** - Multipart parsing, file uploads, structured params

## Requirements

- Perl 5.32+
- [PAGI-Server](https://github.com/jjn1056/PAGI) (provides `pagi-server` and core modules)

## Installation

```bash
cpanm PAGI::Simple
```

This will automatically install PAGI-Server as a dependency.

## Quick Start

```perl
# app.pl
use 5.36;
use PAGI::Simple;

my $app = PAGI::Simple->new;

$app->get('/' => sub ($c) {
    $c->text('Hello, World!');
});

$app->get('/users/:id' => sub ($c) {
    my $id = $c->param('id');
    $c->json({ user_id => $id });
});

$app->post('/echo' => sub ($c) {
    my $body = $c->body;
    $c->text("You sent: $body");
});

$app->to_app;
```

Run with:

```bash
pagi-server app.pl --port 5000
```

## Examples

See the `examples/` directory for complete examples:

- `simple-01-hello/` - Basic HTTP routes
- `simple-02-forms/` - Form handling
- `simple-03-websocket/` - WebSocket chat
- `simple-04-sse/` - Server-Sent Events
- `simple-15-views/` - Templating with views
- `simple-32-todo/` - Full HTMX todo app

## Documentation

See [PAGI::Simple](lib/PAGI/Simple.pm) for full API documentation.

## License

This is free software; you can redistribute it and/or modify it under the same terms as the Perl 5 programming language system itself.

## Author

John Napiorkowski <jjnapiork@cpan.org>
