# syntax=docker/dockerfile:1

# Base image: use Ruby 3.4 slim
ARG RUBY_VERSION=3.4.4
FROM ruby:$RUBY_VERSION-slim

# Set working directory inside container
WORKDIR /rails

# Install system dependencies
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      curl \
      git \
      build-essential \
      libyaml-dev \
      sqlite3 \
      libjemalloc2 \
      libvips \
      nodejs \
      yarn \
      vim \
    && rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/*

# Copy Gemfiles first to leverage caching
COPY Gemfile Gemfile.lock ./

# Install all gems, including development and test
RUN bundle install

# Copy the rest of the app
COPY . .

# Set environment variables for development
ENV RAILS_ENV=development \
    BUNDLE_PATH=/usr/local/bundle \
    BUNDLE_WITHOUT=""

# Optional: create non-root user for convenience
RUN groupadd --system --gid 1000 rails && \
    useradd --uid 1000 --gid 1000 --create-home --shell /bin/bash rails && \
    chown -R rails:rails /rails
USER rails

# Expose default Rails port
EXPOSE 3000

# Default command for dev: open a shell
CMD ["bash"]
