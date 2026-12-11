Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011108;
	b=wSxmeLQuyStLugIcxtq37j2ACcalXPEM+xRSfQmJN02HfpKtiMhYUcPirHLdNtNP4Mz2
	 rneeSXAZjywzIUixNTmMeA+K2PBxCagQ84IekcpjqYX0xUykUlzmhO9WMkof8ZtftDzGQ
	 KsVBZMUOigez3PlN7IoFZgv6MRq29+ijTQcIln5oj4DjfVTUri+wUXABjaC8dGDCHc4fp
	 9ab4QC16e/EEWFEJJvTIw6Q/SY+6hX6s7PScGTbiYp618K2330ZoAxXq4CewCgAofLFuh
	 JaQt/wXqRJptv5UNoPC/ZkZb6b8Y+qeVhkGCdKEDxtqhUjZoMwQ6OEnCy7PSm5U/JOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7dZen+kSifyQ9UAUEu6Vs7sOUxYt1q/Gha0o8Meh1Go=;
	b=rElTbQkYhR61MKvrd28mCN46EZMlYDlWsyLxKLVymPY/lKp8h3qU7vJSDdIIHdcPjoSN
	 K+y3Q2RbvCWHKJbCbEllLADsoIABNjsfMRfURDrWxZ4VZ4zqYGVTFY1rwZ5ES/z9SsZZn
	 c3wmRID7hMGalG/2D/9z0IwhrIUlBzykQq7fuMlPYgInjACV3Cs9JmlUvFXJXai0NOmDH
	 iaBE6HBn7crkd5+spC3vXtN+QCrj93x1nyisNL2sI01izxngVgHdmYiZnBbCIQCvsC+2h
	 cZ2YW0371nWOfDTGSumsRSzBoedQjW/I+tELUEH0thK67ZxBjXQQ74KJ/g6EJ7gN2ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BP7kO2nC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63365606A33C
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 17:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63365606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BP7kO2nC
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55df91cf1e0so33971cf.0
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:45:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797011107; cv=none;
        d=google.com; s=arc-20260327;
        b=fw73y9sYzSXu46m5mUqKMF3EQNhSY5KgAbZ1DEenRLcR8clOxOkJGwor3VfZ0UVCME
         kLX5CdxF0Na3K/+IIj71FvIaTio955HYLnqy8rZMIFYjC28LESwJulqz4rfGkFJXNk8p
         gBzi9ivPuDTBlYgZuN9FXg16bx7qaoHRJ7c9S7ieslbgJBfp9P1moKr1grUCc136qpP5
         qt+ww8xzf456Cy7UP3es73xwC+hW4WTAXl4A7x0jOtm+XoCR4x17PYhNJgXhcjbd00cW
         bJrw14ddINak2Ipankcwbzi1wlNQM1U0oWyI8u8g/ZSMFsVF+bYoveYBxvbewnL39VYT
         RSRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7dZen+kSifyQ9UAUEu6Vs7sOUxYt1q/Gha0o8Meh1Go=;
        fh=Nly5TUOQUU2Q1M/s4kHypCDGPaRaDqR9NMXLMfO6JuQ=;
        b=prsgY1biFi5EWU+7SCZpOx3QTo/lq/sNWE7XRKSdyoa+Bsn4PEQX2fxeW+aiV/P3IQ
         vVJJd1Yw6CCa+0RCQIqYPG1cjvMhX0PbzqnS2tge8oBaVFIXqqsAnOnzDdRo1wkGow+w
         /dhflwH2dZsHF2TjsLlBZKDCC/9NY4GO4131ipA17uL/lo75XOjlzi3s9PhDf6fsusfD
         8u1W4n9pgHOa0yXcL7BVGH0HN7lwj6RK7r7lKN5cBVjBYOug9Aqxu/9op+JB9R639VYY
         zdwwdkJWTbaXWvp+kZp9sU1cB5hYAl7oYvGwJN0h7GTxtd5Jw79Zfc0fM2aKvAry8Jg1
         W37A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797011107; x=1797615907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7dZen+kSifyQ9UAUEu6Vs7sOUxYt1q/Gha0o8Meh1Go=;
        b=BP7kO2nCwtJQLEg7De8GEWs75H1EpBB55bavLo/hNAS46BVGZdC66CQ6jppVUD44y4
         6R8gASH+hzzUWqn8UlZRipg424qTwkOOCXBeEqGHpXbppNjkw4yslpJsCoMk6FsO0Shk
         smCSPPdT2Y6NQV+WH3ol55cmqgqKeMRNM17mxS6ArG915SE2XtWtbKTrw0ZjtBL8ne/7
         Fxo2qYuVZWbY3tsl6Kr8nddbdb7yPno5hnO8M0vRpjnMmnvZEqLfEFrGIzdWZRFT2tVO
         LuJx28J5qBjyKQYjRP78J3W6yAnuCQ3xeqdw0T7J+XaBXpFwnbtgauuNvGG5FCUcTQdh
         zRpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011107; x=1797615907;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7dZen+kSifyQ9UAUEu6Vs7sOUxYt1q/Gha0o8Meh1Go=;
        b=BfNYeN3W29eqJJF3T5wh2F/2zsZf4zJGNbTyyVMBWszRodHEEKNylQMMXk6QJjZB7w
         pfU+6W7ws3dPIOY6tWlTWPkzc79XgNj280UW7ydxKa9SBv3iyUkR6vVPOndLuhLd1l8D
         ekSNSbzJ1RqMuBaECbrrBSlnOV8hCrjqfwwSMfdNNrVx5GpRXMchNpNP7+8ZrQ9OMhSu
         TkErq3w7jQLIPWCYhPuqA2hmZj/nDVRHAKaEs6iAA64IrXWsbeABVSUUNxGSgdSHGJ28
         +ylL9ad8VU3vgc4OZuz78yonc1NeAU/YquiPTT0zuP/8SEDOnpsHtTxlfcZ4ucPgJFiA
         l6Cg==
X-Forwarded-Encrypted: i=1; AL+hErEtEmYr3wn7/thUU+wNMOtX/OF7LYeaJTr/meKSTqHm7fh6EEcXP04wBTW6XnrDYzFJQCstVX+fVVuC/v0zk8rq@vger.kernel.org
X-Gm-Message-State: APuU4Z90o68Z/38RVwyW+GoQU9kZXCx44rFH3/h3fMpk5vjoZ5Gwb43P
	H9n1N+J2x/GgoFRiNyStND5Gg1Pmc8hC24HiBUc460cOV/cRH+DdAXETw+qSnzF4YCFgbVsPi0B
	4ey20c0fyBVfJSoBGhyTYPA9U2OOBGKCiQLeNZsYM
X-Gm-Gg: AZFdTZd0DDHNwdYf0iV1aP9UDacK0figXhboNePhErQDk0poKTA7s0Nm62GVqB6PaQZ
	NM7nNQrBsCps7Ba2kfZ1aYA+Hvxwg2nC91f3iZsrYeQ6zjuEDM5J6wcX0YRrSM2Gke8Ku2pItGl
	EO3IjnW5KaZ7aLNPqRpHlMGjv2Lz2XidV5jKQdNFaBfo2kIAVWfxcm0WJin6yZXM8LnXbuazPes
	3OnSgAIibz06Qzi9oNuVI9897c4p4JiEFUJ3WFoZFZB0/YEDGAiD4fxYTq2uJi2UvOyxuqkTGNX
	8yZVdOiciIAEVWelDwu3etiER8uan3BZWGLm+LrNuWhCO9QelKCLoTOXXODlOZ6M8qh8KovZhgw
	c9G9NiKTlBGya6UucLm1H+ZbCJ9/RxTZoiT0ISsYPpJwnVRBPN6vxpaREcb1n/ewVAf9Cp98MPE
	YjRCAjZ8Pgxvw=
X-Received: by 2002:a05:622a:a958:10b0:55e:6ee6:d0da with SMTP id
 d75a77b69052e-55ea58b95d0mr942071cf.20.1797011106725; Fri, 11 Dec 2026
 09:45:06 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com> <20261211022943.4144106-3-irogers@google.com>
 <039d27d9-4385-43eb-ae07-3e903770b198@linaro.org> <CAP-5=fUSb+z0m3_OYt=1GfeiYOo6+Q7J-K5RgcsxnuxGd7Nn9w@mail.gmail.com>
 <38653315-6ee5-4737-95a7-c89722dac5f1@linaro.org>
In-Reply-To: <38653315-6ee5-4737-95a7-c89722dac5f1@linaro.org>
From: Ian Rogers <irogers@google.com>
Date: Fri, 11 Dec 2026 09:44:54 -0800
X-Gm-Features: Aa3M54pr9BXqc4pYtCNGUXYdN0942oUzY59_6QEzG16tEevSf6os6BrLJvzbUaE
Message-ID: <CAP-5=fVFFJdb2wcmgQzwAbigE1D71xOf67sJjYc6Nthawk5_JQ@mail.gmail.com>
Subject: Re: [PATCH v4 02/11] perf pmu-events: Ignore backup and non-event
 JSON files in metric.py
To: James Clark <james.clark@linaro.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:35=E2=80=AFAM James Clark <james.clark@linaro.org=
> wrote:
>
> On 11/12/2026 16:40, Ian Rogers wrote:
> > On Fri, Dec 11, 2026 at 7:07=E2=80=AFAM James Clark <james.clark@linaro=
.org> wrote:
> >>
> >> On 11/12/2026 02:29, Ian Rogers wrote:
> >>> LoadEvents() in metric.py scans model directories and their parent
> >>> architecture tree for any filename ending in ".json". Editor lockfile=
s
> >>> and backup files ending in ".json", such as Emacs dangling symlinks
> >>> (".#cache.json"), hidden files (".cache.json"), multi-dot backups
> >>> ("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.json"),
> >>> can crash LoadEvents() with FileNotFoundError or pollute the loaded
> >>> event set. Likewise, metricgroups.json files contain JSON objects
> >>> rather than event arrays, and leftover generated files
> >>> (extra-metrics.json, extra-metricgroups.json, legacy-cache.json) do n=
ot
> >>> define raw PMU events.
> >>>
> >>> Add reusable IsValidDirName() and IsValidJsonFilename() helpers along
> >>> with _iter_event_dicts() to filter filenames, check os.path.isfile()
> >>> before opening, verify parsed JSON is a list of dicts before reading
> >>> event keys, and prune empty or dotted/hidden subdirectories during
> >>> os.walk().
> >>>
> >>> Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and=
 allow fallbacks")
> >>> Fixes: e205952db771 ("perf jevents: Validate that all names given an =
Event")
> >>> Signed-off-by: Ian Rogers <irogers@google.com>
> >>> ---
> >>>    tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++------=
----
> >>>    1 file changed, 74 insertions(+), 31 deletions(-)
> >>>
> >>> diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/=
metric.py
> >>> index 5a8418347fcb..c62d0f10948f 100644
> >>> --- a/tools/perf/pmu-events/metric.py
> >>> +++ b/tools/perf/pmu-events/metric.py
> >>> @@ -6,13 +6,70 @@ import json
> >>>    import os
> >>>    import re
> >>>    from enum import Enum
> >>> -from typing import Dict, List, Optional, Sequence, Set, Tuple, Union
> >>> +from typing import Any, Dict, Iterator, List, Optional, Sequence, Se=
t, Tuple, Union
> >>>
> >>>    all_pmus: Set[str] =3D set()
> >>>    all_events: Set[str] =3D set()
> >>>    experimental_events: Set[str] =3D set()
> >>>    all_events_all_models: Set[str] =3D set()
> >>>
> >>> +# Generated JSON filenames written into the output tree rather than =
checked in.
> >>> +GENERATED_JSON_NAMES =3D frozenset({
> >>> +    'legacy-cache.json',
> >>> +    'extra-metrics.json',
> >>> +    'extra-metricgroups.json',
> >>> +})
> >>> +
> >>> +# Backup files created by git mergetool end in .json and would other=
wise look
> >>> +# like valid topic tables.
> >>> +_MERGETOOL_BACKUP_RE =3D re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_=
\d+\.json$')
> >>
> >> This is probably ok, but does seem slightly fragile and potentially
> >> incomplete. Could we not use git to report if the json folder tree is
> >> dirty? As far as I know we already pretty much require git as part of
> >> the build.
> >>
> >> Practically, I'm sure someone won't add any real metrics like
> >> "_BASE1...json", but at the same time other things like shell test
> >> discovery is vulnerable to the same problem, so fixing it here with a
> >> hard coded list doesn't feel right.
> >
> > Good point =E2=80=94 a hardcoded pattern can't catch every possible str=
ay file.
> > Two constraints keep us from relying purely on git:
> >
> > 1. Tarball/distro builds (including `make tarpkg`) and standalone runs
> >     like `tests/shell/jevents_bad_key.sh` don't have a `.git` directory
> >     (similar to how `util/PERF-VERSION-GEN` falls back when `.git` isn'=
t
> >     present).
>
> Isn't it ok to do a bad build in a tarball build where someone has a
> dirty checkout? Seems like an unlikely scenario. I imagine files dropped
> in the tree would be mostly from development which implies presence of
> git. It doesn't have to be perfect.
>
> > 2. Filtering strictly to tracked files (`git ls-files`) would silently
> >     skip a newly added untracked `.json` file while developing new PMU
> >     events before `git add`, and we still need the structural/generated
> >     checks (`os.path.isfile()`, `isinstance(data, list)`, dotfiles, and
> >     `GENERATED_JSON_NAMES` for old->new in-tree bisects).
>
> Yeah that could be annoying, I didn't think of that.
>
> I don't know how obvious it would be if we added something like a readme
> in the json root to say "Only checked in files are considered for the
> build"? It's not such a different requirement than for source files, for
> those only ones manually added to the Makefiles are actually compiled. I
> suppose the nuclear option is to have a hardcoded list of json files in
> a Makefile that's passed to the generator script? That would match the C
> build rules, and could be less annoying than some of the obvious
> problems we've had with json file discovery. I don't think agents would
> have an issue with keeping it up to date. And that also solves a lot of
> stale build issues when there are deleted files, because you have to
> explicitly remove them from the list.
>
> >
> > How about a compromise: when inside a git worktree, have `jevents.py`
> > check `git ls-files --others --exclude-standard` under the arch
> > directory (only when `pmu-events.c` is actually regenerated, so zero
> > overhead on incremental builds) and emit a warning if untracked files
> > are present, while keeping the filename check as the fallback for
> > non-git builds / dangling lockfiles / bisect leftovers? Or if you and
> > Namhyung prefer keeping v4 as-is (or dropping `_MERGETOOL_BACKUP_RE`
> > and relying on the git warning), I'm happy to go either way.
>
> I would say a warning for git worktrees and no fallback at all for
> non-git. I'd prefer simplicity over other things like speed and
> completeness, but I'm also not that set on anything in particular.

Thanks for the review and the Reviewed-by! That makes a lot of sense -
simplifying this is definitely better.

For v5 I'll drop the backup-filename regex (`_MERGETOOL_BACKUP_RE`) and
multi-dot backup heuristics from `metric.py` and `pmu-events/Build`,
keeping only the minimal structural/bisect checks (dotfiles,
`os.path.isfile()`, `isinstance(data, list)`, `metricgroups.json`, and
`GENERATED_JSON_NAMES` so old->new in-tree bisects without `make clean`
keep working), and add a simple git worktree warning in `jevents.py`
when untracked JSON/CSV files are present under `pmu-events/arch/` (with
no fallback outside git).

An explicit Makefile list of JSONs is an interesting thought too, though
with ~1,015 files and the write-if-changed source manifest in patch 5
already handling deleted files, keeping discovery + the git warning
avoids extra churn here.

I'll carry your Reviewed-by on the unchanged patches in v5 and let you
take a quick look at the simplified patches (2, 3, 5) once posted.

Thanks,
Ian
