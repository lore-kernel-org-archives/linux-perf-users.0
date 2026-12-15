Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361244;
	b=ea6IpGbgPIQaTpRclE0gM6PluErVhfrDDH8ItQ/261V5rl13jLjSU8uIsD90BYzW0FHP
	 b4LgOITCJyisO2fyqOYUA4BYmMSgfVqf7mCH+IhVx6erKBga8NoZ8ThRhLLZsQNAalbic
	 viqQlBRbtOdqy3fOAlpxOJx9CKfTfLQkuxV1AtULjXDy3hNVuqU1gACId+M2k9mChUQUO
	 bK7qmiM7hbWTnbJ3vzdsdLwO8r4eek5itiiC800r+Nsnv6EjSWdVoeitorxBCF8ZQko0Z
	 1t262LoPmEjNpEYbMOi0WzDQVtIm6xKsdzCnYaIeRXSlYv9I9Gv0C7uvxleVOdwW84A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361244;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CrUCAOHU5DZbk4N6fJBNmfmvLZA+I8eqQeNZzH0dbiI=;
	b=ZbjUB5lgKlcjOLmBL/PtpuGFk5ZfHMVHbYDAbcEzzDwviRFoBw2Af49tKupKl0V9SvPE
	 KqbrJ0vhm2BrJvdkn6oYDwb5j3ghUs5CmIT0iwF8HrycCuIRLCywK4vNW9N0t7fptrScF
	 nFL01i3t2jwJ0jsuTeKe1+193xvMAL/IVGlBPDgGsNiax+xzL6MoCaKeMhOF3n3yf7hvL
	 yW/ceP8QPQ48iBQz8OJVg/EK7FGP05KexqkOVthODh9r4LC2umLLUT6MNSLZCAKh35j/E
	 AIYxJZTbvMecbLBFNG6eQP/8qYYLiwB9DPw5ilxWmIO3dfnC+70cBO0l7NUgBWKDnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBQH6HpE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFC6606A31D;
	Tue, 15 Dec 2026 19:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBQH6HpE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013DF1F00936;
	Tue, 15 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361244;
	bh=CrUCAOHU5DZbk4N6fJBNmfmvLZA+I8eqQeNZzH0dbiI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FBQH6HpENI47KfnomV2exl1TJsVBRUHoPHBuNLxM7pCltlcI9inX2i+HxBJPg3nHb
	 t0ukJM4zs7bjD7Wyc00qoAb47hdCKH72nxOP2wt0lzs9SEl+/rrCnmFmPqTA9juHiJ
	 4350s4FW0uj2DvWwxHSQSFVAtStymv38ic6WdD3Q5GnLXwaI+8mVZh4KaRp6fZCRGb
	 xUME6D454oPdowsr4EAMMYiqb/wfHfDHra0Wl3q3PH4bpsIedE5Sc/goNsH+hqJ8a0
	 ScOEQqIxeW4IYszbgIOHXfleTnGTJdks4XUwM8f4KBDyRm0vYbXPIO+Dz5XA/YoHVS
	 JdpkJCn5w+jRw==
Date: Tue, 15 Dec 2026 11:00:42 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v24] perf stat: Refuse a group mixing tool and kernel
 events
Message-ID: <ayGOWg-h1LkLIVuX@google.com>
References: <20261215061340.253331-1-takano32@gmail.com>
 <20261215160512.1227308-1-takano32@gmail.com>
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
In-Reply-To: <20261215160512.1227308-1-takano32@gmail.com>

Hello,

On Tue, Dec 15, 2026 at 04:05:12PM +0000, TAKANO Mitsuhiro wrote:
> A tool event has no kernel counterpart: user_time and system_time read
> /proc/stat, or /proc/<pid>/stat for a workload, and duration_time keeps its
> value in perf itself.  perf-list(1) says events from different PMUs cannot
> be grouped except for some software events, and the tool PMU counts as
> software, so a tool event stays in the group the user wrote.
> 
> A group of a tool event and an event from a different software PMU, such as
> cpu-clock, is split by the parser, and evlist__check_cpu_maps() takes out
> members whose CPUs do not match the leader under -a or -C.  hwmon and drm
> events are from PMUs perf does not open with perf_event_open() either, so a
> group that mixes one of them with an event the kernel opens cannot be
> counted.  What is left is a group that holds both kinds of event.
> 
> Before this change, with user_time or system_time as the leader,
> get_group_fd() handed the procfs descriptor to the members and the kernel
> rejected each with EBADF.  With duration_time as the leader there was no
> descriptor, so the members got -2 and failed with EINVAL, "broken group
> leader" appearing only in the debug log.  A DEBUG=1 build asserted in the
> BUG_ON(fd == -1 && leader->supported) in get_group_fd() first; the early
> returns this change adds make that BUG_ON unreachable on these paths, and
> the BUG_ON on leader->core.fd is gone.  Either way perf stat printed the
> tool event and "<not supported>" for the rest of the group:
> 
>   $ perf stat -e '{user_time,cycles}' -- sleep 0.05
>                    0      user_time
>      <not supported>      cycles
> 
> Before this change too, with a kernel event as the leader, the members did
> open, but the group read failed with ENOSPC.  perf asked the kernel for
> leader->core.nr_members entries, which included the tool event, while the
> kernel filled in one entry fewer; the rest of the group came out as
> "<not counted>".  That was the shape of
> -e '{cycles,instructions,duration_time}', which had not been counted since
> commit 6828d6929b76 ("perf evsel: Refactor tool events").
> 
> Counting such a group means moving the leader to a kernel event and letting
> the group read skip the tool members; that is left to a separate series.
> Splitting the tool event out and warning, as evlist__check_cpu_maps() does,
> would let the kernel events count, but the tool event would lose the
> group's window and the warning is easy to miss in a script.  The braces are
> the user's explicit request, so perf stat should not quietly reinterpret
> them.  Ian's "perf pmu: Don't treat tool PMU as a kernel software PMU for
> event grouping" splits it in the parser and this check then has nothing to
> refuse; Hang's patch opens the members with group_fd = -1 instead, which
> this check preempts.  Only one of the three should be applied.
> 
> Refuse the group before the workload is started:
> 
>   A tool event cannot be grouped with kernel events: user_time
> 
> That is followed by "Put it outside the braces", as in
> -e '{cycles,instructions},duration_time'.  perf stat used to leave the rest
> of the group uncounted and exit 0; it now exits 22.  Namhyung Kim preferred
> the refusal to counting the events one by one.
> 
> Every group is checked, not only one led by an event perf does not open: a
> member from a software PMU takes the PMU name of a leader that is not, so a
> group led by a hardware or uncore event keeps the tool event and the parser
> does not split it either.  The check classifies the members of every
> group whose leader is still in the evlist in a single linear pass over the
> evlist, indexed by leader->core.idx, and checks the leaders in a second
> linear pass:
> --for-each-cgroup clones every group once per cgroup, and
> perf_evlist__remove() can unlink a member without decrementing
> leader->core.nr_members, so walking from each leader until nr_members are
> seen would degrade to O(N^2) when a cloned group has a stale count.
> 
> A leader that has no perf_event_open() descriptor, such as a tool event, a
> hwmon or drm event, or a retire-latency event, returns -2 before its fd
> array is read, so leader->core.fd is no longer dereferenced unchecked.  The
> -2 for a leader that was skipped leaves errno alone: a strong group that
> failed with EACCES keeps reporting the perf_event_paranoid diagnostic
> instead of turning into "Invalid argument", and a weak group whose leader
> was skipped is not split by an open that never ran.  A weak group led by an
> event perf does not open is left to the weak group handling in the open
> loop, which splits it: get_group_fd() returns -2 for such a leader and the
> member fails with EINVAL.  A weak group led by an event perf opens has no
> member that fails to open, so nothing splits it and it is refused like a
> strong one.  evsel__enable_cpu(), evsel__enable(), evsel__disable_cpu() and
> evsel__disable() now skip a member whose fd array is NULL as well, which is
> the case a retire-latency member reaches when it stays in the group.
> record__open() also retries a weak group once: a member that cannot be
> taken out of its group because arch_evsel__must_be_in_group() holds it left
> the retry loop without a way out.
> 
> get_group_fd() now returns -2 with EINVAL for a leader whose core.fd is
> NULL, which a leader that the CPU map propagation removed from the evlist
> reaches on a hybrid machine under -C: the member is in a weak group, the
> leader's node is self-linked and its fd is NULL.  record__open() stores the
> return value of evlist__reset_weak_group() in its loop cursor, so returning
> the removed leader looped forever on the self-linked node.  That helper now
> returns the first former member of the group when the leader's node is
> empty; perf stat ignores the return value, and perf record reopens the
> members from there, including those before the one that failed to open.
> Not measured here, as this machine is not hybrid.
> 
> A retire-latency (:R) event is read by the TPEBS reader rather than opened
> with perf_event_open(), and evsel__group_read_nr_members() takes it out of
> the group read, so it takes no group fd and sits in a group as a member
> like any other.  A strong group it leads is refused instead: its members
> would be opened with group_fd from a leader that has none, get_group_fd()
> returns -2 and they fail with EINVAL; a weak group is left to the weak
> group handling, so -e '{cycles:R,cycles}:W' is not refused.  That only
> holds where the parser leaves the event as the leader; the x86 group
> ordering moves a retire-latency event out of the leader position, and the
> group is then left to the open path.
> A group of tool events and a retire-latency event is accepted, as no event
> in it is opened with perf_event_open() at all.  Measured here, where the
> ordering keeps the leader: -e '{cycles:R,cycles}' exits 22 and
> -e '{user_time,cycles:R}' exits 0.  Whether such a group is counted on a
> machine that reports retire latency could not be measured, since no kernel
> event opens.
> 
> The weak flag of a group is taken from its kernel members, which is what
> __run_perf_stat() checks when it splits a weak group, not only from the
> leader: the x86 sort keeps a group merged under a metric leader from
> passing weak_group down, so a leader-only flag would leave a group that
> nothing splits.  get_group_fd() reports an unopened leader before it maps
> a hybrid CPU, so a group that perf record opens without
> evlist__check_cpu_maps() gets the same answer as perf stat.
> 
> The test no longer requires cycles to be printed when no hardware cycles
> event can be counted: the evsel falls back to task-clock or is renamed, and
> the group output is still checked.  It requires a tool event to be counted
> rather than printed as "<not supported>", and strips the running
> percentage and any metric comment before comparing names, so a hybrid run
> that counts one core type is told apart from one that counts nothing: the
> hybrid case passes only when every name in the "<not counted>" column was
> counted somewhere.  A name may carry a PMU prefix, as in
> cpu_core/cycles/u, a /modifier or a :modifier, so the checks compare the
> event name alone.  The -C case names a PMU with a cpus file that covers an
> online CPU, and takes the CPU from that PMU's cpus file intersected with
> the online CPUs, so neither the CPU nor the event can be dropped and the
> group reaches the check on a hybrid machine.  A
> kernel-led group is refused as well, and a group that mixes them behind a
> group that does not is refused too.  A group led by a software PMU event is
> accepted in either order, since the parser splits it before the check runs.
> A weak group led by a tool event must not be refused, so the test now fails
> when the run exits 22 there instead of accepting the refusal as a pass.
> 
> I built perf and ran tools/perf/tests/shell/stat+tool_group.sh here:
> Success, 7 skips because no kernel event can be opened with
> perf_event_paranoid=4, -a is not usable, and this machine is neither hybrid
> nor reports retire latency.  This build exits 22 with the message above for
> {user_time,cycles}, {cycles,user_time}, {cycles,duration_time},
> {cycles,instructions,duration_time},
> {user_time,system_time},{user_time,cycles} and {cycles,user_time}:W, and
> exits 0 for {user_time,system_time}, {task-clock,user_time},
> {user_time,task-clock}, {duration_time,cycles}:W and
> {system_time,cycles}:W.  The two task-clock groups print "events were
> regrouped to match PMUs", which is the parser splitting them: a tool
> member takes the PMU name of a leader only when that leader is not from a
> software PMU, and task-clock is one.  The two weak groups are not split by
> the parser -- the tool event leads the group and stays in it -- so what
> splits them is the weak group handling, when the kernel event fails to
> open.  The "<not counted>" output this change
> removes was not re-observed here because no kernel event opens.
> checkpatch.pl --strict: 0 errors, 1 warning for the new test file.

Thanks for all the work iterating through the edge cases on this.  The
overall direction looks good, but v24 has grown quite large and combines
a few distinct fixes into a single patch.  Could we clean it up and split
it into a small series?

1. Always split weak groups (:W) upfront regardless of event order.
   Right now, '{duration_time,cycles}:W' is accepted (and split during
   the open loop), while '{cycles,duration_time}:W' is refused with
   exit 22.  That order-dependent behavior is surprising to users.

   Since ':W' explicitly asks perf to fall back to splitting when events
   cannot be grouped, it would be cleaner to always split mixed weak
   groups upfront in check_unopened_in_group() regardless of whether the
   tool/unopened event is the leader or a member (using
   evsel__remove_from_group() without setting reset_group, so the first
   open pass opens them directly).  Strong mixed groups continue to be
   refused in either order.  Splitting weak groups before open also
   avoids feeding mixed weak groups into the open/enable paths in the
   first place.

2. Split unrelated fixes into separate patches
   - The perf record / evlist__reset_weak_group() infinite-loop fixes
     (builtin-record.c and util/evlist.c) are independent bugs and
     should be their own patch.
   - The util/evsel.c changes (get_group_fd() and NULL core.fd guards in
     evsel__enable*()/evsel__disable*()) would also be cleaner as a
     separate preparatory patch.  Also, checking !evsel->core.fd once
     for non-tool events in evsel__enable*()/evsel__disable*() (or in
     libperf) would cover both leaders and members instead of repeating
     member->core.fd checks in four group loops.

3. Trim the documentation, commit message, and shell test
   - Documentation/perf-stat.txt: please keep this concise and
     user-facing (a few lines explaining that tool/hwmon/drm events are
     not opened via perf_event_open(), so strong mixed groups are
     refused and weak mixed groups are split; put them outside the
     braces), rather than documenting internal parser/TPEBS/errno
     details.
   - Commit message: please summarize the final behavior concisely and
     drop the intermediate per-version Sashiko Link:/Reported-by: tags.
   - tests/shell/stat+tool_group.sh: 480 lines is quite heavy for this
     check.  With weak groups always split upfront, we should be able to
     trim it down to the essential cases (refused strong groups in both
     orders, split weak groups in both orders, tool-only groups, and
     basic -p/-C/-a coverage).

Thanks,
Namhyung


> 
> Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/sashiko-outbox-227849@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-231330@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-232396@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-249097@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-249088@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-260106@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-265944@kernel.org/
> Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98c51@gmail.com/
> Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
> Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
> Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.com/
> Link: https://lore.kernel.org/all/CAP-5=fUOaOWU2bk5tzYGcbbY30-py9een3R7AitMw8eTN13+aA@mail.gmail.com/
> Link: https://lore.kernel.org/all/sashiko-outbox-270059@kernel.org/
> Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Cc: Ian Rogers <irogers@google.com>
> Suggested-by: Namhyung Kim <namhyung@kernel.org>
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
> ---
> v24: Address the Sashiko review of v23.
> 
>      get_group_fd() now answers -2 with EINVAL for a leader whose core.fd is
>      NULL, and a leader whose CPU map ends up empty is unlinked from the
>      evlist by the CPU map propagation.  With a weak group on a hybrid
>      machine under -C the member is in the group, the leader's node is
>      self-linked and its fd is NULL; record__open() then put the removed
>      leader back into its evlist__for_each_entry() cursor and looped
>      forever.  evlist__reset_weak_group() now returns the first former
>      member of the group when the leader's node is empty; perf stat ignores
>      that return value and perf record reopens the members from there,
>      including those before the one that failed to open.  Not measured
>      here, as this machine is not hybrid.
> 
>      stat+tool_group.sh: Success, 7 skipped; checkpatch --strict 0 errors,
>      1 warning (new test file without a MAINTAINERS entry).
> 
>  tools/perf/Documentation/perf-stat.txt    |  36 ++
>  tools/perf/builtin-record.c               |   2 +-
>  tools/perf/builtin-stat.c                 | 146 +++++++
>  tools/perf/tests/shell/stat+tool_group.sh | 480 ++++++++++++++++++++++
>  tools/perf/util/evlist.c                  |  16 +-
>  tools/perf/util/evsel.c                   | 102 ++++-
>  6 files changed, 767 insertions(+), 15 deletions(-)
>  create mode 100755 tools/perf/tests/shell/stat+tool_group.sh
