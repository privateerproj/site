---
title: "Privateer: 2026 in review"
description: What changed in Privateer in 2026, and what is still to come
date: 2026-12-31
type: docs
---

In 2026, Privateer became an OpenSSF project, and running a security evaluation got a lot closer to a single command.

[Privateer](https://privateerproj.com) checks whether software and infrastructure meet a set of security requirements. It runs plugins that do the testing, then writes the results in a format other tools can read. The requirements come from outside Privateer, so the people who write the rules and the people who test them can work equally well separately or together.

## A new home at OpenSSF

In October, [Privateer joined the OpenSSF Sandbox](https://openssf.org/blog/2026/10/13/introducing-privateer-ai-assisted-security-compliance-evaluation-framework-joins-the-openssf-sandbox/) as part of the ORBIT Working Group. The project began with engineering work from Sonatype, Revanite and Microsoft, and it’s now moving to neutral, community-led governance.

The community grew too. About 45 people contributed code across the project’s repositories this year. The command-line tool and SDK had more than 650 commits between them, including automated updates, up from 176 in 2025\.

## Easier to run

* **A shorter name.** The command is now `pvtr`, and you can install it with Homebrew.  
* **One place to find plugins.** Plugins are published to [grc.store](https://grc.store), and you can search for, install and update them from the command line.  
* **Help getting started.** December’s releases added `pvtr init` to write a starter config and `pvtr doctor` to check your setup.

## Easier to trust

A tool that judges security has to be trustworthy itself. Plugins on grc.store are now signed, and Privateer verifies the signature when it installs one from there. It also checks that an installed plugin hasn’t changed before running it. Releases of `pvtr` now come with signed build provenance.

We also added AI, carefully. It’s optional, and it helps with evidence that ordinary checks can’t read, such as a written security policy. Standard checks run first, uncertain results are marked for review, and a person makes the final call.

## Put to work on open source

Other projects build on Privateer too. OpenSSF’s ORBIT Working Group maintains a [GitHub repository scanner](https://github.com/ossf/pvtr-github-repo-scanner), built as a Privateer plugin, that checks repositories against the [Open Source Project Security (OSPS) Baseline](https://baseline.openssf.org). It’s governed independently of Privateer, though the two share maintainers. Every requirement in the Baseline versions it includes now has a check, although some still need a person to confirm the result. The same scanner powers the security results in [LFX Insights](https://insights.linuxfoundation.org/).

## Part of something bigger

Privateer is one of several independent projects in the Gemara ecosystem. **Gemara** itself provides the shared format for requirements and results. **Common Cloud Controls** uses it to describe what secure cloud services look like, and the **OSPS Baseline** uses it to do the same for open source projects. **Privateer** takes in Gemara-compatible documents, tests whether real systems measure up, and writes its results as Gemara-compatible documents too.

These projects share maintainers as well as a format, so what we learn in one quickly reaches the others.

## What’s next

The move to community-led governance continues. If there’s a system you’d like to evaluate, building a plugin is a great way to start.

Thank you to everyone who wrote code, reported bugs, reviewed changes and asked good questions this year. To join in, visit [privateerproj.com](https://privateerproj.com), pick up an issue [on GitHub](https://github.com/privateerproj), or say hello in \#privateer on the OpenSSF Slack.
