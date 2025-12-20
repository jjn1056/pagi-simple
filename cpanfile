# PAGI::Simple dependencies
# Install with: cpanm --installdeps .

requires 'perl', '5.032';

# Core PAGI server (provides PAGI::App::Directory, PAGI::Util::AsyncFile)
requires 'PAGI::Server', '0.001';

# Async framework
requires 'Future::AsyncAwait', '0.66';

# Templating
requires 'Template::EmbeddedPerl', '0.001015';

# Utilities
requires 'JSON::MaybeXS', '1.004003';
requires 'Hash::MultiValue', '0.16';
requires 'Cookie::Baker', '0.11';
requires 'Module::Runtime', '0.016';
requires 'Apache::LogFormat::Compiler', '0.36';

# Optional: Valiant form integration
recommends 'Valiant', '0.001';

# Testing
on 'test' => sub {
    requires 'Test2::V0', '0.000159';
};

# Development
on 'develop' => sub {
    requires 'Dist::Zilla', '6.030';
    requires 'Dist::Zilla::Plugin::MetaJSON';
    requires 'Dist::Zilla::Plugin::MetaResources';
    requires 'Dist::Zilla::Plugin::MetaNoIndex';
    requires 'Dist::Zilla::Plugin::Prereqs::FromCPANfile';
};
