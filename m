Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014158;
	b=RfsB3AJV/3rXAJA0zLjLcUOn70FsCcx2JwOlvuulamgSbZ80dDLDNZJjtYZLn1mIXZkd
	 Y+5JWzhSC7pQxsRtnUWNr78FUoDzRLr02K9sXN96Oy5bw1vfxMKBPse4Hrk77QYk9ZPmz
	 8LJ+9McVmI03TpNCUoZn3IS3YwqgSkrfZBdUbtm8EttmPCiZh7mX47bpISQMxWRTvsW6K
	 h5tjh17gCmgs8gvIEqkx68/DxTLIPc4MJhBYaEJ0U6idEFyGkFSYI6K9CbYyKbfllhHE/
	 TfnSb6QDUt3s5JT1wWBT23FzD3B7kfKPFahuYbmSQ7Rkd86jirHN3LZR/A4qqUGxvNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014158;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jiqHYHeWpEJt1Adb16aePHdzrx/+7zRvYXB42H77eYw=;
	b=xGXWtUb1WzqyGBy7j0skaITHo8iKRtvR9u8e+RMKXiY5EQFFp1YasdnvMzKlt021VdJ2
	 gNkWx6vemIuzL2QoBzL3FdgJgP1ghlCe2uY4e7Kgd15xjcxLdP7B8mQIx16EyZ6B5OpO7
	 nm4wKaziyiS9iDdHHvbVGlWctKn7NL+8++08Ftyfax2JQoQzxUAiAAmsu9VOmbBvKoKVZ
	 K2rIfcuH2Rcwet4GwboeAeXdFW589/YiB2aup/vZZus+jKSV2c8O17zpQ6uMcSKHb7vb0
	 Mizx1zVRn3n99vT1i4Mm0axZcmwlu28kk1SH73olKWI2x7HoUsFEchP1YHq8ukbrepQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3l0BLo2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827F1606A331;
	Fri, 11 Dec 2026 18:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3l0BLo2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6EF01F01562;
	Fri, 11 Dec 2026 18:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014158;
	bh=jiqHYHeWpEJt1Adb16aePHdzrx/+7zRvYXB42H77eYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f3l0BLo2jUQT5Ovxo2GB3CQ6NlCYaVe0cEF2z4f0XJ54xXURp+G4u3cAtmsw2bzld
	 G8Bk+NlolFRrjipxdKSg8yj4UZMVWVk1c1DXWk5lC40K9TNL//xUNT94BxAW3P4pHn
	 NPiyw0e1tdRIgjrA8GXSOIpsHVcAbMAi56BpFH6dun7dDUzwXla8tAwABwAHpbAjWi
	 UcFQ8NhT6Nb84Iq7K+V5vvLPPmrPWAR9pOlFh83YdDZTa2rmmmQCVv2uH72rZwywch
	 2d+vwGdIQRIyae2bFkhHTPEhFyVkv+al+O9t4rUmThGhCa1tG/hnZD8PeHElL9ZYXQ
	 jqohY3KS37utg==
Date: Fri, 11 Dec 2026 10:35:56 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>
Subject: Re: [PATCH v4 02/11] perf pmu-events: Ignore backup and non-event
 JSON files in metric.py
Message-ID: <axxCjPTuwT8F7Cee@google.com>
References: <20261211022943.4144106-1-irogers@google.com>
 <20261211022943.4144106-3-irogers@google.com>
 <039d27d9-4385-43eb-ae07-3e903770b198@linaro.org>
 <CAP-5=fUSb+z0m3_OYt=1GfeiYOo6+Q7J-K5RgcsxnuxGd7Nn9w@mail.gmail.com>
 <38653315-6ee5-4737-95a7-c89722dac5f1@linaro.org>
 <CAP-5=fVFFJdb2wcmgQzwAbigE1D71xOf67sJjYc6Nthawk5_JQ@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAP-5=fVFFJdb2wcmgQzwAbigE1D71xOf67sJjYc6Nthawk5_JQ@mail.gmail.com>

Hello,

On Fri, Dec 11, 2026 at 09:44:54AM -0800, Ian Rogers wrote:
> On Fri, Dec 11, 2026 at 9:35 AM James Clark <james.clark@linaro.org> wrote:
> >
> > On 11/12/2026 16:40, Ian Rogers wrote:
> > > On Fri, Dec 11, 2026 at 7:07 AM James Clark <james.clark@linaro.org> wrote:
> > >>
> > >> On 11/12/2026 02:29, Ian Rogers wrote:
> > >>> LoadEvents() in metric.py scans model directories and their parent
> > >>> architecture tree for any filename ending in ".json". Editor lockfiles
> > >>> and backup files ending in ".json", such as Emacs dangling symlinks
> > >>> (".#cache.json"), hidden files (".cache.json"), multi-dot backups
> > >>> ("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.json"),
> > >>> can crash LoadEvents() with FileNotFoundError or pollute the loaded
> > >>> event set. Likewise, metricgroups.json files contain JSON objects
> > >>> rather than event arrays, and leftover generated files
> > >>> (extra-metrics.json, extra-metricgroups.json, legacy-cache.json) do not
> > >>> define raw PMU events.
> > >>>
> > >>> Add reusable IsValidDirName() and IsValidJsonFilename() helpers along
> > >>> with _iter_event_dicts() to filter filenames, check os.path.isfile()
> > >>> before opening, verify parsed JSON is a list of dicts before reading
> > >>> event keys, and prune empty or dotted/hidden subdirectories during
> > >>> os.walk().
> > >>>
> > >>> Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and allow fallbacks")
> > >>> Fixes: e205952db771 ("perf jevents: Validate that all names given an Event")
> > >>> Signed-off-by: Ian Rogers <irogers@google.com>
> > >>> ---
> > >>>    tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++----------
> > >>>    1 file changed, 74 insertions(+), 31 deletions(-)
> > >>>
> > >>> diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
> > >>> index 5a8418347fcb..c62d0f10948f 100644
> > >>> --- a/tools/perf/pmu-events/metric.py
> > >>> +++ b/tools/perf/pmu-events/metric.py
> > >>> @@ -6,13 +6,70 @@ import json
> > >>>    import os
> > >>>    import re
> > >>>    from enum import Enum
> > >>> -from typing import Dict, List, Optional, Sequence, Set, Tuple, Union
> > >>> +from typing import Any, Dict, Iterator, List, Optional, Sequence, Set, Tuple, Union
> > >>>
> > >>>    all_pmus: Set[str] = set()
> > >>>    all_events: Set[str] = set()
> > >>>    experimental_events: Set[str] = set()
> > >>>    all_events_all_models: Set[str] = set()
> > >>>
> > >>> +# Generated JSON filenames written into the output tree rather than checked in.
> > >>> +GENERATED_JSON_NAMES = frozenset({
> > >>> +    'legacy-cache.json',
> > >>> +    'extra-metrics.json',
> > >>> +    'extra-metricgroups.json',
> > >>> +})
> > >>> +
> > >>> +# Backup files created by git mergetool end in .json and would otherwise look
> > >>> +# like valid topic tables.
> > >>> +_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
> > >>
> > >> This is probably ok, but does seem slightly fragile and potentially
> > >> incomplete. Could we not use git to report if the json folder tree is
> > >> dirty? As far as I know we already pretty much require git as part of
> > >> the build.
> > >>
> > >> Practically, I'm sure someone won't add any real metrics like
> > >> "_BASE1...json", but at the same time other things like shell test
> > >> discovery is vulnerable to the same problem, so fixing it here with a
> > >> hard coded list doesn't feel right.
> > >
> > > Good point — a hardcoded pattern can't catch every possible stray file.
> > > Two constraints keep us from relying purely on git:
> > >
> > > 1. Tarball/distro builds (including `make tarpkg`) and standalone runs
> > >     like `tests/shell/jevents_bad_key.sh` don't have a `.git` directory
> > >     (similar to how `util/PERF-VERSION-GEN` falls back when `.git` isn't
> > >     present).
> >
> > Isn't it ok to do a bad build in a tarball build where someone has a
> > dirty checkout? Seems like an unlikely scenario. I imagine files dropped
> > in the tree would be mostly from development which implies presence of
> > git. It doesn't have to be perfect.
> >
> > > 2. Filtering strictly to tracked files (`git ls-files`) would silently
> > >     skip a newly added untracked `.json` file while developing new PMU
> > >     events before `git add`, and we still need the structural/generated
> > >     checks (`os.path.isfile()`, `isinstance(data, list)`, dotfiles, and
> > >     `GENERATED_JSON_NAMES` for old->new in-tree bisects).
> >
> > Yeah that could be annoying, I didn't think of that.
> >
> > I don't know how obvious it would be if we added something like a readme
> > in the json root to say "Only checked in files are considered for the
> > build"? It's not such a different requirement than for source files, for
> > those only ones manually added to the Makefiles are actually compiled. I
> > suppose the nuclear option is to have a hardcoded list of json files in
> > a Makefile that's passed to the generator script? That would match the C
> > build rules, and could be less annoying than some of the obvious
> > problems we've had with json file discovery. I don't think agents would
> > have an issue with keeping it up to date. And that also solves a lot of
> > stale build issues when there are deleted files, because you have to
> > explicitly remove them from the list.
> >
> > >
> > > How about a compromise: when inside a git worktree, have `jevents.py`
> > > check `git ls-files --others --exclude-standard` under the arch
> > > directory (only when `pmu-events.c` is actually regenerated, so zero
> > > overhead on incremental builds) and emit a warning if untracked files
> > > are present, while keeping the filename check as the fallback for
> > > non-git builds / dangling lockfiles / bisect leftovers? Or if you and
> > > Namhyung prefer keeping v4 as-is (or dropping `_MERGETOOL_BACKUP_RE`
> > > and relying on the git warning), I'm happy to go either way.
> >
> > I would say a warning for git worktrees and no fallback at all for
> > non-git. I'd prefer simplicity over other things like speed and
> > completeness, but I'm also not that set on anything in particular.
> 
> Thanks for the review and the Reviewed-by! That makes a lot of sense -
> simplifying this is definitely better.
> 
> For v5 I'll drop the backup-filename regex (`_MERGETOOL_BACKUP_RE`) and
> multi-dot backup heuristics from `metric.py` and `pmu-events/Build`,
> keeping only the minimal structural/bisect checks (dotfiles,
> `os.path.isfile()`, `isinstance(data, list)`, `metricgroups.json`, and
> `GENERATED_JSON_NAMES` so old->new in-tree bisects without `make clean`
> keep working), and add a simple git worktree warning in `jevents.py`
> when untracked JSON/CSV files are present under `pmu-events/arch/` (with
> no fallback outside git).
> 
> An explicit Makefile list of JSONs is an interesting thought too, though
> with ~1,015 files and the write-if-changed source manifest in patch 5
> already handling deleted files, keeping discovery + the git warning
> avoids extra churn here.
> 
> I'll carry your Reviewed-by on the unchanged patches in v5 and let you
> take a quick look at the simplified patches (2, 3, 5) once posted.

Actually I've added this (v4) to the tmp branch.  It'd be easier if I
merge it with James' tag and follow up separately.

Thanks,
Namhyung

