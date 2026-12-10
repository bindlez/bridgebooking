# Bridge Booking

**A small Rails application for booking drivers to scheduled trips.**

An administrator creates trips in batches, assigns a driver, and exports the
day as a CSV. Drivers sign in and see their own schedule.

Built with Ruby on Rails 8.1, SQLite, Hotwire (Turbo and Stimulus) and Devise.
It ships with a Dockerfile, Kamal deploy hooks and a GitHub Actions workflow.

## What it does

| Area | Routes | What it does |
|---|---|---|
| Admin schedules | `/admin/schedules` | List, show, edit, update and destroy a trip |
| Batch create | `/admin/schedules/new_batch` | Create many trips at once, then export them as CSV |
| Admin drivers | `/admin/drivers` | List, show, create, update and destroy a driver |
| Driver view | `/schedules` | The signed-in driver's own trips |
| Root | `/` | Sends an admin to `/admin`, a driver to their schedule, a guest to sign-in |

## Run it locally

You need Ruby from `.ruby-version` and SQLite.

```sh
bin/setup            # install gems, prepare the database
bin/dev
```

Open <http://localhost:3000>. There is no seed data: sign up, then set the
`admin` flag on your user in the Rails console to reach `/admin`.

```sh
bin/rails console
> User.first.update(admin: true)
```

## Tests and checks

```sh
bin/rails test       # unit and integration tests
bin/rubocop          # style
```

The CI workflow runs five jobs on every push: a Ruby security scan
(`brakeman`), a gem audit (`bundler-audit`), a JavaScript audit
(`importmap audit`), RuboCop and the test suite, plus the system tests.

## Deploy

The app is set up for Kamal: `Dockerfile`, `.kamal/` deploy hooks and
`.kamal/secrets`. Production uses its own SQLite database file under `storage/`,
so a deploy needs a persistent volume.

## Status

Early build. The admin side works end to end; the driver side and the booking
rules are still simple. There is no live demo, because the app needs a database
and a login.

## License

MIT. See [LICENSE](LICENSE).
