---
description: How scheduled jobs run on `MACHINE:main`, how each run is logged, and how failures and the weekly report reach you by email.
applies-to: `MACHINE:main`
---

# Jobs and email

Applies to: `MACHINE:main`. Names: `DOC:docs_conventions`([../docs_conventions.md](../docs_conventions.md)).

Every scheduled job runs the same way (`PRINCIPLE:jobs-run-from-timers`([../docs_principles.md](../docs_principles.md#jobs-run-from-timers))):

1. A `TIMER:` starts the job at its time (`DOC:jobs-and-email_timers`([jobs-and-email_timers.md](jobs-and-email_timers.md))).
2. `SCRIPT:run-job(sh)` runs the job's script, logs the run, and emails you if the job failed (`DOC:jobs-and-email_run-job`([jobs-and-email_run-job.md](jobs-and-email_run-job.md))).
3. The email goes out through `PACKAGE:msmtp` from your Gmail account (`DOC:jobs-and-email_email`([jobs-and-email_email.md](jobs-and-email_email.md))).
4. Once a week, `SCRIPT:report_health(py)` emails a report on the whole machine (`DOC:jobs-and-email_health-report`([jobs-and-email_health-report.md](jobs-and-email_health-report.md))).

<!-- pages:start -->
| Page | About |
|---|---|
| `DOC:jobs-and-email_timers`([jobs-and-email_timers.md](jobs-and-email_timers.md)) | The systemd user timers that start every scheduled job, the schedule, and how to add, run, pause or remove a job. |
| `DOC:jobs-and-email_run-job`([jobs-and-email_run-job.md](jobs-and-email_run-job.md)) | The wrapper that runs every scheduled job, logs each run, and emails you only when a job fails. |
| `DOC:jobs-and-email_email`([jobs-and-email_email.md](jobs-and-email_email.md)) | How `MACHINE:main` sends email (failure emails, the weekly report): `PACKAGE:msmtp` through your Gmail account, with the password kept out of every file. |
| `DOC:jobs-and-email_health-report`([jobs-and-email_health-report.md](jobs-and-email_health-report.md)) | The weekly health report, run on `MACHINE:main` and also covering `MACHINE:backup-server`: what it checks, how to read it, and how to run it now. |
| `DOC:jobs-and-email_system-jobs`([jobs-and-email_system-jobs.md](jobs-and-email_system-jobs.md)) | The scheduled jobs that come with Ubuntu and installed packages (not yours), on both machines: what each does, and crash reports. |
<!-- pages:end -->
