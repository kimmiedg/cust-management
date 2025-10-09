# Base image
FROM ruby:3.4.4-slim

# Set working directory
WORKDIR /rails

# Install system dependencies
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      curl \
      git \
      build-essential \
      libyaml-dev \
      libjemalloc2 \
      libvips \
      libpq-dev \
      nodejs \
      yarn \
      vim \
    && rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/*

# Copy Gemfiles and install all gems (including dev/test)
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy app code
COPY . .

# Optional: non-root user for convenience
RUN groupadd --system --gid 1000 rails && \
    useradd --uid 1000 --gid 1000 --create-home --shell /bin/bash rails && \
    chown -R rails:rails /rails
USER rails

# Expose Rails port
EXPOSE 3000

# Default command: open a shell
CMD ["bash"]
