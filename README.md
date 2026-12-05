# README

## 1. Overview

Users can like or dislike stories. Each user can have only one active vote per story. If a user changes their vote, the existing vote is updated while the previous voting activity remains recorded in Rails Event Store.

### Features

- Like and Dislike functionality.
- One active vote per user per event.
- Immutable voting history using Rails Event Store.
- UPSERT for efficient vote insertion and updates.
- Display like, dislike, and total vote counts.
- Database-level constraints for data integrity.
- Event-driven projection to maintain current voting state.

## 2. Installation and Setup

Install dependencies:

```bash
bundle install
```

### Generate/RUN database migration

Run migrations:

```bash
bin/rails db:migrate
```

### ENV Variables
```
CLERK_SECRET_KEY=sk_secret_key
CLERK_PUBLIC_KEY=pk_public_key
BILLETTO_KEYPAIR="{api_key:api_secret}"

```

### Services (job queues, cache servers, search engines, etc.)

```
  SyncEventsToStoryJob.perform_later
```
This job is responsible to sync stories from Billetto to internal DB Story table.

```
  Billetto::Event.fetch_events
```
this service is responsible to fetch the events from Billetto.

```
  Voting::Projection

```
this is the subscriber to fetch the events from event_liked & event_disliked.

