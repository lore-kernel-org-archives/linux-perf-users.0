Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244710;
	b=BKDHDQWsmwW1HWrmYPyJgHoD14H4EBHkO/G/d/KOJlBWbGDWQJOYlgSwe2RS03ruKbri
	 hYDSKUwXr+EctpfHYGgWLLUODYRO68a3yM4TDhO7RmKkwRNAqByEKMXeOt/W9qMSmQnBs
	 j768L7D8NQAPbrrojhhbXbHiy58N5rIAFIbyHKR3ZO73C9HvjHkgxTG/A41lNxVa2zrxi
	 M8QQLGHCwWfU4y4AWoOGlns/FFnvIVPYavIN+nbnbxiEI5sCSG6PgY2jExLG0kcFmNEuG
	 zYY/LB8dNHoZ9PG+6MfSXBmsebxqMwrHMMybeFPEzlZ0lf9b4PnQrvlkeSsVhJ2P3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C8bla+0zyRbz/YJS6hFj+HeB7kK46UW1EIFnvBsLwto=;
	b=z4YnDs+xc7512RYeuVQg9iHR9K7jOeWclPZkrJ6XGgCAgutR2b6KMGJ/dHP1Gvf2SWRC
	 7z+IOQAfslFmPm0i4tDfSIlDL3fMhhFyzaK7z40fxZCAFlxwuzlDaS4L77j+/PzNn4QpS
	 ZeuyAAZaIcZy01R9OtC/rqRu527j71/LgsJT0sIeO+mM/xcmQ3zF4h8qWThcDIO9ZYHt4
	 uZufz5e7YK3XmdfWWWQPCZmx2l2CQJ/fyf2Zo3r06CNPlT/OdNUN6vuN78EKqM/WOwoFL
	 EfgfFdOjLg+/LLGSd3bSXI3ybtyU/cWlJldnC0qAHxG3/qD2LjnqillGV+VaIazKcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOoKB7D4;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6CA606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOoKB7D4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389abda70cbso4149833eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 02:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244709; x=1797849509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8bla+0zyRbz/YJS6hFj+HeB7kK46UW1EIFnvBsLwto=;
        b=BOoKB7D4y6OGWI+Fd7KF9zkFXySb4HP/MbaR09t4Iy/7IOiN8MuFVloHdQNz2SzEWu
         C0Gq+93I9D7yffVi2wrR9/9fXDHOVueUEUrfJ4DWju9Ug8YVWEYUqssb+6c2aihOq2Kx
         BoiuQ/0rf1dQrB9k1Kbn7cwiDc8kTbDXZi8UkH6ZpAaIXALaCczdmPbC2S6wv/yDOZZX
         H4COYsPfeHSRsBElowX6ML+QxPzuPJXhruPHQdHlyWSOgD1DH9GVh2Rxjjr5wR8Vt+7W
         3pSNrv2epYm+OH31TtP3K3idMsiBf0b1x8+V4GL3fIfisBEjgr84hiXzY2hCTs9MlCEy
         7G4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244709; x=1797849509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8bla+0zyRbz/YJS6hFj+HeB7kK46UW1EIFnvBsLwto=;
        b=vCSWHetwG3ZZlbkJwrwH6jy7Xw3AMgdVwM2JEaViGlHujmL5BWFqPIDdmOUo3QWoJB
         y9Mb9KQ23HrRn2hqo/dWdm4vE9gPrKYhwcmXZQ5tf+/xG4V71eIMqg/NRBReGoF3ooJO
         U22bcehCHWnGBVrAtpWVaRj5juq50GWEuIwv2uQ3aq9JE/ygsVT+bygS1F09TVHaFQYi
         QpQRAYVj5PLViRRUNj7+oOb8Hv8Z5eBDyeAYwvQsHn63B3Z9+meV/h8mar4Rh7C6oIBc
         DVUUMHZFrkbgMk5Em/TGTorZyUA9h2u+qvHrkrLPf0W2CKcpIi6GW2FWynEVsBLFABWD
         RVpw==
X-Gm-Message-State: AB4q+uHnQa3vaNI5RiOEhYA0l/nSBsFsNGpioxmeA55+f7z1GVFNDzzD
	UiDSLwDNmME0AWcF7ZbHVkF0ARlmgPpdvWMV2qUry0exI7K17Db2kUxec1mBeVSD
X-Gm-Gg: AZFdTZe6nJ7lo+UcaqYN4Oh5EFuw1jta9KQsSc00oOiG0OMozCndVNuZPEa7PXq6swy
	q6kGxWsvfQ0Gjdw8irFKsfLNoF6Uxw4YtMXD4sMEvMd6jctAkk9mwrOHrFiEuavNSvN8W1DcYgv
	8Ncj8lxbWq2eMTIWZjzuQiJPx6+UfRscZtlPJNQ7H3ETZHPyUq814dWDWzJFFpyJ1irX5KkG9EP
	OYNyU2BjW2E394AYWQnoEiJYGzkLSal8mSO+9M3ThH+TZy/J+1jNE7X0oGBg7Xp8+EFIB4iJW8w
	+T2b6lMt8bGoGpSNvLU01wMgL62FwIYr5tiVNYPCcecq5olFYDG9d7RVI3xIbHAEqYFLtQYCP65
	6g8tOIezYd5th2r7I9gFAo1kuCSdDMkXfJWEQFTNBezcXNMd8ujf69LzRUJsH2pfMonTJywGK4x
	b8cmD48FiFYBQeOFTu1PblFpvgJowJBC1eeAarQMKfdcGPUyWhhHuB14Flv2lQPCDAfphsxSMFC
	D16b5aeFWDwEV/1dk3A0EEWpXuhryq0Yen+bPIGnfG29/mTLnCP9TvRe12Fwsk/6qM1Zk/4HivK
	tjaX/NJ/Itl3wc2wmNyb
X-Received: by 2002:a05:7301:d8f:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-389f61ed76cmr7932529eec.3.1797244708161;
        Mon, 14 Dec 2026 02:38:28 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm24936151eec.23.2026.12.14.02.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:38:27 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v20] perf stat: Refuse a group mixing tool and kernel events
Date: Mon, 14 Dec 2026 10:38:22 +0000
Message-ID: <20261214103822.4062332-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214093243.3941497-1-takano32@gmail.com>
References: <20261214093243.3941497-1-takano32@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A tool event has no kernel counterpart: user_time and system_time read
/proc/stat, or /proc/<pid>/stat for a workload, and duration_time keeps its
value in perf itself.  perf-list(1) says events from different PMUs cannot
be grouped except for some software events, and the tool PMU counts as
software, so a tool event stays in the group the user wrote.

A group of a tool event and an event from a different software PMU, such as
cpu-clock, is split by the parser, and evlist__check_cpu_maps() takes out
members whose CPUs do not match the leader under -a or -C.  hwmon and drm
events are from PMUs perf does not open with perf_event_open() either, so a
group that mixes one of them with an event the kernel opens cannot be
counted.  What is left is a group that holds both kinds of event.

Before this change, with user_time or system_time as the leader,
get_group_fd() handed the procfs descriptor to the members and the kernel
rejected each with EBADF.  With duration_time as the leader there was no
descriptor, so the members got -2 and failed with EINVAL, "broken group
leader" appearing only in the debug log.  A DEBUG=1 build asserted in the
BUG_ON(fd == -1 && leader->supported) below first; the early returns above
now make that BUG_ON unreachable on these paths, and the BUG_ON on
leader->core.fd is gone.  Either way perf stat printed the tool event and
"<not supported>" for the rest of the group:

  $ perf stat -e '{user_time,cycles}' -- sleep 0.05
                   0      user_time
     <not supported>      cycles

Before this change too, with a kernel event as the leader, the members did
open, but the group read failed with ENOSPC.  perf asked the kernel for
leader->core.nr_members entries, which included the tool event, while the
kernel filled in one entry fewer; the rest of the group came out as
"<not counted>".  That was the shape of
-e '{cycles,instructions,duration_time}', which had not been counted since
commit 6828d6929b76 ("perf evsel: Refactor tool events").

Counting such a group means moving the leader to a kernel event and letting
the group read skip the tool members; that is left to a separate series.
Splitting the tool event out and warning, as evlist__check_cpu_maps() does,
would let the kernel events count, but the tool event would lose the
group's window and the warning is easy to miss in a script.  The braces are
the user's explicit request, so perf stat should not quietly reinterpret
them.  Ian's "perf pmu: Don't treat tool PMU as a kernel software PMU for
event grouping" splits it in the parser and this check then has nothing to
refuse; Hang's patch opens the members with group_fd = -1 instead, which
this check preempts.  Only one of the three should be applied.

Refuse the group before the workload is started:

  A tool event cannot be grouped with kernel events: user_time

That is followed by "Put it outside the braces", as in
-e '{cycles,instructions},duration_time'.  perf stat used to leave the rest
of the group uncounted and exit 0; it now exits 22.  Namhyung Kim preferred
the refusal to counting the events one by one.

Every group is checked, not only one led by an event perf does not open: a
member from a software PMU takes the PMU name of a leader that is not, so a
group led by a hardware or uncore event keeps the tool event and the parser
does not split it either.  The check visits each group once, from its
leader, as the members are not adjacent when evlist__check_cpu_maps() takes
one out, and stops the walk of a group once leader->core.nr_members is
reached: --for-each-cgroup clones every group once per cgroup, and the
number of comparisons must not grow with the square of the evlist.  That
count is an upper bound and not an exact one, as perf_evlist__remove()
unlinks a member without decrementing it: a group whose count is stale is
walked to the end of the evlist rather than misread.

A leader that has no perf_event_open() descriptor, such as a tool event, a
hwmon or drm event, or a retire-latency event, returns -2 before its fd
array is read, so leader->core.fd is no longer dereferenced unchecked.  The
-2 for a leader that was skipped leaves errno alone: a strong group that
failed with EACCES keeps reporting the perf_event_paranoid diagnostic
instead of turning into "Invalid argument", and a weak group whose leader
was skipped is not split by an open that never ran.  A weak group led by an
event perf does not open is left to the weak group handling in the open
loop, which splits it: get_group_fd() returns -2 for such a leader and the
member fails with EINVAL.  A weak group led by an event perf opens has no
member that fails to open, so nothing splits it and it is refused like a
strong one.  evsel__enable_cpu(), evsel__enable(), evsel__disable_cpu() and
evsel__disable() now skip a member whose fd array is NULL as well, which is
the case a retire-latency member reaches when it stays in the group.
record__open() also retries a weak group once: a member that cannot be
taken out of its group because arch_evsel__must_be_in_group() holds it left
the retry loop without a way out.

A retire-latency (:R) event is read by the TPEBS reader rather than opened
with perf_event_open(), and evsel__group_read_nr_members() takes it out of
the group read, so it takes no group fd and sits in a group as a member
like any other.  A group it leads is refused instead: its members would be
opened with group_fd from a leader that has none, get_group_fd() returns -2
and they fail with EINVAL.  A retire-latency case therefore has to name the
leader, not the member, so a group of tool events and one of them is
accepted, as no event in it is opened with perf_event_open() at all.  That
-e '{cycles:R,cycles}' now exits 22 and -e '{user_time,cycles:R}' exits 0,
measured here; whether such a group is counted on a machine that reports
retire latency could not be measured, since no kernel event opens.

The test no longer requires cycles to be printed when no hardware cycles
event can be counted: the evsel falls back to task-clock or is renamed, and
the group output is still checked.  It requires a tool event to be counted
rather than printed as "<not supported>", strips the running percentage in
both passes so a hybrid run that counts one core type is told apart from
one that counts nothing, and takes for the hybrid case only a name that
appears both counted and uncounted.  A name may carry a PMU prefix, as in
cpu_core/cycles/u, so the counting check accepts one.  The -C case names
the core PMU that covers the CPU and takes the CPU from that PMU's cpus
file intersected with the online CPUs, so neither the CPU nor the event can
be dropped and the group reaches the check on a hybrid machine.  A
kernel-led group is refused as well, and a group that mixes them behind a
group that does not is refused too.  A group led by a software PMU event is
accepted in either order, since the parser splits it before the check runs.
A weak group led by a tool event must not be refused, so the test now fails
when the run exits 22 there instead of accepting the refusal as a pass.

I built perf and ran tools/perf/tests/shell/stat+tool_group.sh here:
Success, 7 skips because no kernel event can be opened with
perf_event_paranoid=4, -a is not usable, and this machine is neither hybrid
nor reports retire latency.  This build exits 22 with the message above for
{user_time,cycles}, {cycles,user_time}, {cycles,duration_time},
{cycles,instructions,duration_time},
{user_time,system_time},{user_time,cycles} and {cycles,user_time}:W, and
exits 0 for {user_time,system_time}, {task-clock,user_time},
{user_time,task-clock}, {duration_time,cycles}:W and
{system_time,cycles}:W.  The two task-clock groups print "events were
regrouped to match PMUs", which is the parser splitting them: a tool
member takes the PMU name of a leader only when that leader is not from a
software PMU, and task-clock is one.  The two weak groups are not split by
the parser -- the tool member takes the PMU name of cycles and stays in
the group -- so what splits them is the weak group handling, when the
kernel event fails to open.  The "<not counted>" output this change
removes was not re-observed here because no kernel event opens.
checkpatch.pl --strict: 0 errors, 1 warning for the new test file.

Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-227849@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-231330@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-232396@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249097@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249088@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-260106@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-265944@kernel.org/
Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98c51@gmail.com/
Suggested-by: Namhyung Kim <namhyung@kernel.org>
Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
Cc: Ian Rogers <irogers@google.com>
Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.com/
Link: https://lore.kernel.org/all/CAP-5=fUOaOWU2bk5tzYGcbbY30-py9een3R7AitMw8eTN13+aA@mail.gmail.com/
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v20: Address the Sashiko review of v19, on retire-latency events.

     v19 kept a retire-latency (:R) event out of the set of members perf does
     not open, so -e '{user_time,cycles:R}' was refused although no event in
     it is opened with perf_event_open(), contrary to perf-stat.txt.  The
     classification now looks at the position of the :R event: it takes no
     group fd, so as a member it sits in the group like any other, while as
     a leader it leaves the members without a descriptor to open with and
     the group is refused, naming the leader.  A weak group led by a :R
     event is left to the weak group handling like one led by a tool event.

     Measured here (perf_event_paranoid=4): {cycles:R,cycles} exits 22 with
     the refusal (was 0), {user_time,cycles:R} and
     {user_time,system_time,cycles:R} exit 0 (were 22), {cycles,cycles:R},
     {user_time,cycles:R}:W and {cycles:R,cycles}:W still exit 0.  Whether a
     group with a :R member is counted on a machine that reports retire
     latency could not be measured here.

     The test no longer expects {user_time,system_time,cycles:R} to be
     refused: it checks that such a group is not refused and that
     {cycles:R,cycles} is refused with the retire-latency leader named.
     stat+tool_group.sh: Success, 7 skipped; checkpatch --strict 0 errors,
     1 warning.

 tools/perf/Documentation/perf-stat.txt    |  30 ++
 tools/perf/builtin-record.c               |   2 +-
 tools/perf/builtin-stat.c                 | 134 ++++++
 tools/perf/tests/shell/stat+tool_group.sh | 523 ++++++++++++++++++++++
 tools/perf/util/evsel.c                   | 104 ++++-
 5 files changed, 778 insertions(+), 15 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh

diff --git a/tools/perf/Documentation/perf-stat.txt b/tools/perf/Documentation/perf-stat.txt
index 8ea17da89976..ca1b0ca581ae 100644
--- a/tools/perf/Documentation/perf-stat.txt
+++ b/tools/perf/Documentation/perf-stat.txt
@@ -65,6 +65,36 @@ report::
 	Multiple PMU instances are typical for uncore PMUs, so the prefix
 	'uncore_' is also ignored when performing this match.
 
+	Tool events such as duration_time and user_time are read by perf
+	stat itself and have no event in the kernel; a hwmon event
+	reads a sysfs file and a drm event reads /proc/<pid>/fdinfo.
+	None of them is opened with perf_event_open.  A group that holds
+	both such an event and an event perf opens with
+	perf_event_open() is refused, whatever the order, as in
+	-e '{user_time,cycles}' and -e '{cycles,duration_time}', instead
+	of printing the events and leaving part of the group uncounted.
+	Put the event outside the braces instead, as in
+	-e '{cycles,instructions},duration_time'.  The parser splits a
+	group whose members are from different PMUs and warns that events
+	were regrouped, so a group the split reaches is not refused: a
+	member from a software PMU takes the PMU name of the first member
+	that is not, which keeps a tool event in a group led by a
+	hardware or uncore event and splits a tool event from cpu-clock,
+	since both of them are software PMUs.  A member whose CPUs do not
+	match the CPUs of the leader is taken out of the group before it
+	is checked, which is what -a can cause.  A group that holds no
+	event perf opens with perf_event_open() is accepted.  A
+	retire-latency event (:R) is read by the TPEBS reader and takes
+	no group fd, so it is a member of a group like any other and the
+	group read leaves it out; a group it leads is refused, as it
+	leaves the members without a descriptor to open with.  A weak
+	group (:W) led by such an event is left to the weak group
+	handling, which splits it when a member fails to open with EINVAL
+	or EBADF, so -e '{duration_time,cycles}:W' splits while
+	-e '{cycles,duration_time}:W' is refused: no member of the latter
+	fails to open, so nothing splits it.  A member perf stat does not
+	open itself keeps no descriptor of its own and is skipped when the
+	group is enabled or disabled.
 
 -i::
 --no-inherit::
diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 085d3648a30a..d12cd368a9a5 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -1384,7 +1384,7 @@ static int record__open(struct record *rec)
 			}
 			if ((errno == EINVAL || errno == EBADF) &&
 			    pos->core.leader != &pos->core &&
-			    pos->weak_group) {
+			    pos->weak_group && !pos->reset_group) {
 			        pos = evlist__reset_weak_group(evlist, pos, true);
 				goto try_again;
 			}
diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 37752d6bfef4..b1fdf092fd0d 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2469,6 +2469,135 @@ static int parse_tpebs_mode(const struct option *opt, const char *str,
 }
 #endif // HAVE_ARCH_X86_64_SUPPORT
 
+/*
+ * An event perf does not open with perf_event_open has no event in the
+ * kernel: a tool event like user_time is read from a file such as
+ * /proc/stat or computed in perf itself, hwmon reads a sysfs file, and
+ * drm reads /proc/<pid>/fdinfo.  A group that mixes one with an event
+ * the kernel opens cannot be counted.  get_group_fd() has no group fd to
+ * hand to the members when the leader is such an event, so the members
+ * cannot be in a kernel group with it; with a kernel event as the leader
+ * the members do open, but the group read is rejected as the kernel
+ * knows only the members it opened.  perf stat used to leave the rest of
+ * the group uncounted in both cases, when the CPU maps had not split the
+ * group first; refuse the group instead.  A group with no event the
+ * kernel opens is left alone, as perf reads each event in it.  A weak
+ * group led by such an event is left to the weak group handling in the
+ * open loop, which splits it when a member fails to open.
+ */
+static int check_unopened_in_group(struct evlist *evlist)
+{
+	struct evsel *evsel, *leader;
+
+	/*
+	 * evlist__expand_cgroup() clones every group once per cgroup, so the
+	 * evlist can hold many copies of the same group: visit every group
+	 * once, from its leader, and stop the walk of a group once all of
+	 * its members are seen, which keeps the check linear in the size of
+	 * the evlist.
+	 *
+	 * A group only mixes them when it holds a member perf does not open,
+	 * so walk the groups and classify the members of each one.
+	 * The set is the members from a PMU that is not opened with
+	 * perf_event_open(), plus a retire-latency event when it is the
+	 * leader: the TPEBS reader takes it out of the group read and it
+	 * takes no group fd, so as a member it sits in the group while as
+	 * a leader it leaves the members without a descriptor to open with.
+	 * The check has to look at every group: the parser keeps a tool
+	 * event in a group led by an event from a PMU that is not a
+	 * software PMU, as the member then takes the PMU name of the
+	 * leader, so a group led by an event perf opens can mix them too.
+	 * perf stat has a few such members per group at most, and a group
+	 * is refused as a whole with the name of the member at fault.
+	 */
+	evlist__for_each_entry(evlist, evsel) {
+		struct evsel *pos, *unopened = NULL;
+		bool has_kernel = false, weak = false;
+		int nr_members = 0;
+
+		/*
+		 * Visit a group once, from its leader: a group holding
+		 * several members perf does not open would otherwise be
+		 * walked once for each of them.
+		 */
+		if (!evsel__is_group_leader(evsel))
+			continue;
+		leader = evsel;
+		if (leader->core.nr_members < 2)
+			continue;
+
+		/*
+		 * Classify the leader and its members in evlist order.  The
+		 * leader itself is included: it may be the event the message
+		 * names, and it has to be counted with the group.  The
+		 * parser puts the leader first and keeps the members of a
+		 * group together, so start at the leader rather than at the
+		 * head of the evlist, which --for-each-cgroup would walk
+		 * again for every clone of the group.
+		 */
+		pos = leader;
+		evlist__for_each_entry_from(evlist, pos) {
+			if (pos != leader && !evsel__has_leader(pos, leader))
+				continue;
+			/*
+			 * A retire-latency event is read by the TPEBS
+			 * reader and takes no group fd, so as a member it
+			 * sits in the group like any other; as a leader it
+			 * leaves its members without a descriptor to open
+			 * with, which is the case to refuse.
+			 */
+			if (evsel__is_non_perf_event_open_pmu(pos) ||
+			    (pos == leader && evsel__is_retire_lat(pos))) {
+				if (!unopened)
+					unopened = pos;
+			} else if (!evsel__is_retire_lat(pos)) {
+				has_kernel = true;
+			}
+			weak |= pos->weak_group;
+			/*
+			 * nr_members is an upper bound, not an exact
+			 * count: perf_evlist__remove() unlinks a member
+			 * without decrementing it, as the CPU map check
+			 * does on a hybrid system, so such a group is
+			 * walked to the end of the evlist instead.
+			 */
+			if (++nr_members >= leader->core.nr_members)
+				break;
+		}
+
+		if (!has_kernel)
+			continue;
+
+		/*
+		 * A weak group led by an event perf does not open is left to
+		 * the weak group handling in the open loop for the kernel
+		 * events in it: get_group_fd() returns -2 for such a leader,
+		 * the open fails with EINVAL, and that is what splits the
+		 * group.  A weak group led by an event perf opens is refused
+		 * like a strong one, as no member of it fails to open and
+		 * splits it.
+		 */
+		if (weak && (evsel__is_non_perf_event_open_pmu(leader) ||
+			     evsel__is_retire_lat(leader)))
+			continue;
+
+		if (!unopened)
+			continue;
+
+		if (evsel__is_tool(unopened)) {
+			pr_err("A tool event cannot be grouped with kernel events: %s\n",
+			       evsel__name(unopened));
+		} else {
+			pr_err("An event perf does not open cannot be grouped with kernel events: %s\n",
+			       evsel__name(unopened));
+		}
+		pr_err("Put it outside the braces, as in -e '{cycles,instructions},duration_time'.\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 int cmd_stat(int argc, const char **argv)
 {
 	struct opt_aggr_mode opt_mode = {};
@@ -2947,6 +3076,11 @@ int cmd_stat(int argc, const char **argv)
 
 	evlist__check_cpu_maps(evsel_list);
 
+	if (check_unopened_in_group(evsel_list)) {
+		status = -EINVAL;
+		goto out;
+	}
+
 	/*
 	 * Initialize thread_map with comm names,
 	 * so we could print it out on output.
diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests/shell/stat+tool_group.sh
new file mode 100755
index 000000000000..737aaf61e79d
--- /dev/null
+++ b/tools/perf/tests/shell/stat+tool_group.sh
@@ -0,0 +1,523 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf stat tool events in an event group (no_mlock)
+
+set -e
+export LC_ALL=C
+
+out=
+stderr=
+err=0
+skipped=0
+
+cleanup() {
+  rm -f "${out}" "${stderr}"
+
+  trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+  echo "Unexpected signal in ${FUNCNAME[1]}"
+  cleanup
+  exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+out=$(mktemp /tmp/__perf_test.stat_tool_group.XXXXXX)
+stderr=$(mktemp /tmp/__perf_test.stat_tool_group.XXXXXX)
+
+# A tool event has no event in the kernel: perf reads it from a file such
+# as /proc/stat, or computes it in perf itself, so it cannot be counted in
+# a group that is opened with perf_event_open().  Such a group used to
+# print the tool event and leave the rest of the group uncounted, so perf
+# stat has to say what is wrong instead.
+#
+# A group led by a software PMU event is split by the parser: software,
+# tracepoint and breakpoint events are software PMUs, so a tool member
+# keeps its own PMU name and the two members end up in different groups.
+# A group led by a hardware or uncore event is not split -- the member
+# takes the PMU name of the leader -- so the cases below put the tool
+# event before and after such a leader, and the check refuses both.
+
+# A counted event has a number in the first column; an event perf stat
+# could not open prints "<not supported>" instead.  Requiring the number
+# keeps a "<not counted>" line from being read as a counted cycles.  On a
+# hybrid machine perf prefixes the PMU name, as in cpu_core/cycles/u, so
+# the name may be preceded by a PMU prefix.
+counted() {
+  local name="$1" pattern
+
+  pattern="^[[:space:]]*[0-9][0-9,.]*[[:space:]]+([^/ ]+/)?(${name})"
+  pattern="${pattern}([/:][^ ]*)?([[:space:]]+\\([^)]*%\\))?[[:space:]]*$"
+  grep -qE "${pattern}" "${out}"
+}
+
+# Whether this kernel lets the user open a hardware event decides whether
+# the accepted cases can show a measured value at all.  An event that is
+# not supported prints a "<not supported>" line even when perf stat exits 0.
+kernel_events=1
+if ! perf stat -e cycles -o "${out}" -- true 2> /dev/null ||
+   grep -q "<not supported>" "${out}" ||
+   ! counted cycles; then
+  kernel_events=0
+fi
+
+# CPU-wide events need root or perf_event_paranoid <= 0, so -a can fail even
+# when a per-thread event works.
+syswide=1
+if ! perf stat -a -e cycles -o /dev/null -- true 2> /dev/null; then
+  syswide=0
+fi
+
+refused() {
+  local group="$1" tool="$2" rc=0
+  shift 2
+
+  echo "Testing that perf stat refuses ${group}$(if [ "$#" -gt 0 ]; then echo " $*"; fi)"
+  perf stat "$@" -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" = 0 ]; then
+    echo "perf stat accepted ${group}  [Failed]"
+    err=1
+    return
+  fi
+  if [ "${rc}" != 22 ]; then
+    echo "perf stat failed with ${rc}, expected 22  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+  if ! grep -qE "^A tool event cannot be grouped with kernel events: (${tool})([/:][^ ]*)?$" \
+      "${stderr}"; then
+    echo "perf stat failed without naming ${tool} as a tool event  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+  if ! grep -q "Put it outside the braces" "${stderr}"; then
+    echo "perf stat failed without saying how to write it  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+}
+
+# The message may name either tool event of a group that holds two of them,
+# so accept either name; the refusal itself still has to be there.
+refused_either() {
+  local group="$1" tool1="$2" tool2="$3" rc=0 pattern
+
+  pattern="^A tool event cannot be grouped with kernel events: "
+  pattern="${pattern}(${tool1}|${tool2})([/:][^ ]*)?\$"
+
+  echo "Testing that perf stat refuses ${group}"
+  perf stat -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" != 22 ]; then
+    echo "perf stat did not refuse ${group} with 22 (${rc})  [Failed]"
+    cat "${stderr}"
+    err=1
+    return
+  fi
+  if ! grep -qE "${pattern}" "${stderr}"; then
+    echo "perf stat refused ${group} without naming a tool event  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+}
+
+# A hybrid machine expands an unqualified cycles into one evsel per core PMU
+# and counts only the core type the task ran on, so that name shows up both
+# counted and as "<not counted>", possibly with a PMU prefix, a metric
+# comment, and a running percentage after it.  Every name in the
+# "<not counted>" column has to be counted somewhere for the group to have
+# been counted at all; a group that counted nothing shows a name in the
+# "<not counted>" column only, which is the regression to catch.
+hybrid_core_types() {
+  awk 'function bare(name) {
+         gsub(/\/$/, "", name)
+         sub(/^[^\/]*\//, "", name)
+         return name
+       }
+       /<not counted>/ {
+         sub(/[[:space:]]*\([^)]*%\)[[:space:]]*$/, "")
+         sub(/#.*$/, "")
+         if (NF > 1)
+           uncounted[bare($NF)] = 1
+         next
+       }
+       {
+         sub(/[[:space:]]*\([^)]*%\)[[:space:]]*$/, "")
+         sub(/#.*$/, "")
+         if ($1 ~ /^[0-9][0-9,.]*$/ && NF > 1)
+           counted[bare($NF)] = 1
+       }
+       END {
+         for (name in uncounted)
+           if (!(name in counted))
+             exit 1
+         exit 0
+       }' "${out}"
+}
+
+# The events named after the group have to show up in the output.
+# A retire-latency event takes no group fd, so it is not the event the check
+# refuses, and a group that holds only tool events and one of them has no
+# event perf opens with perf_event_open().  Counting it needs a PMU that
+# reports retire latency, so only the refusal is checked here.
+not_refused() {
+  local group="$1" rc=0
+
+  echo "Testing that perf stat accepts ${group}"
+  perf stat -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" = 22 ]; then
+    echo "perf stat refused ${group}  [Failed]"
+    cat "${stderr}"
+    err=1
+  elif grep -q "cannot be grouped with kernel events" "${stderr}"; then
+    echo "perf stat refused ${group} and exited ${rc}  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+}
+
+# A group led by an event perf does not open leaves the members without a
+# descriptor to open with, so it is refused and the leader is the event named.
+refused_unopened() {
+  local group="$1" name="$2" rc=0 pattern
+
+  pattern="^An event perf does not open cannot be grouped with kernel events: "
+  pattern="${pattern}(${name})([/:][^ ]*)?\$"
+
+  echo "Testing that perf stat refuses ${group}"
+  perf stat -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" != 22 ]; then
+    echo "perf stat did not refuse ${group} with 22 (${rc})  [Failed]"
+    cat "${stderr}"
+    err=1
+    return
+  fi
+  if ! grep -qE "${pattern}" "${stderr}"; then
+    echo "perf stat refused ${group} without naming ${name}  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+  if ! grep -q "Put it outside the braces" "${stderr}"; then
+    echo "perf stat refused ${group} without saying how to write it  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+}
+
+accepted() {
+  local group="$1" name rc=0
+
+  shift
+  echo "Testing that perf stat accepts ${group}"
+  perf stat -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" != 0 ]; then
+    cat "${stderr}"
+    echo "perf stat failed for ${group} (${rc})  [Failed]"
+    err=1
+    return
+  fi
+  if grep -q "cannot be grouped with kernel events" "${stderr}"; then
+    cat "${stderr}"
+    echo "perf stat refused ${group}  [Failed]"
+    err=1
+    return
+  fi
+  for name in "$@"; do
+    case "${name}" in
+      cycles|cycles:*|instructions|instructions:*)
+        # When no hardware cycles event can be counted, cycles falls back to
+        # task-clock and the evsel is renamed, so it need not appear.
+        [ "${kernel_events}" = 0 ] && continue ;;
+      *)
+        # perf reads a tool event itself, so the kernel's permissions do not
+        # decide whether it is counted: "<not supported>" here is a bug.
+        if ! counted "${name}"; then
+          echo "perf stat did not count ${name}  [Failed]"
+          cat "${out}"
+          err=1
+        fi
+        continue ;;
+    esac
+    if ! grep -q -- "${name}" "${out}"; then
+      echo "perf stat did not print ${name}  [Failed]"
+      cat "${out}"
+      err=1
+    fi
+  done
+  if grep -q "<not supported>" "${out}"; then
+    if [ "${kernel_events}" = 1 ]; then
+      echo "perf stat could not open an event in ${group}  [Failed]"
+      cat "${out}"
+      err=1
+    else
+      paranoid=$(cat /proc/sys/kernel/perf_event_paranoid 2>/dev/null || echo unknown)
+      echo "perf stat could not open an event in ${group} (paranoid=${paranoid})  [Skipped]"
+      skipped=$((skipped + 1))
+    fi
+  elif grep -q "<not counted>" "${out}"; then
+    if [ "${kernel_events}" = 1 ] && hybrid_core_types; then
+      echo "perf stat counted only one core type of ${group}  [Skipped]"
+      skipped=$((skipped + 1))
+    else
+      echo "perf stat did not count an event in ${group}  [Failed]"
+      cat "${out}"
+      err=1
+    fi
+  fi
+}
+
+# The tool event first among the refused cases, then it as a member of a
+# group led by a hardware event: the check does not depend on the order
+# within a group the parser keeps together.
+refused '{user_time,cycles}' user_time
+refused '{user_time,instructions}' user_time
+refused '{duration_time,instructions}' duration_time
+refused '{duration_time,cycles,user_time}' duration_time
+refused '{user_time,cycles,instructions}' user_time
+# A retire-latency event is a member of a group like any other, so a group
+# that holds one and tool events is accepted; a group it leads is refused,
+# as the members would have no descriptor to open with.  Whether the open
+# reads such a group cannot be checked without a PMU that reports retire
+# latency, so the acceptance is a refusal check only.
+not_refused '{user_time,system_time,cycles:R}'
+refused_unopened '{cycles:R,cycles}' cycles:R
+
+# A group led by a kernel event keeps the tool member: it takes the PMU
+# name of the leader, so the parser does not split the group and the check
+# has to refuse it.
+refused '{cycles,user_time}' user_time
+refused '{cycles,duration_time}' duration_time
+refused '{cycles,instructions,duration_time}' duration_time
+
+# Every group is checked, not only the first one: a group that mixes them
+# behind a group that does not has to be refused as well.
+refused '{user_time,system_time},{user_time,cycles}' user_time
+
+# A weak group led by a kernel event has no member that fails to open, so
+# nothing splits it and it is refused like a strong one.
+refused '{cycles,user_time}:W' user_time
+
+# A group led by a software PMU event is split by the parser before the
+# check gets to it, in either order: a software leader does not hand its
+# PMU name to a tool member, so the two are no longer one group.
+accepted '{task-clock,user_time}' user_time
+accepted '{user_time,task-clock}' user_time
+
+# -p keeps the any-CPU map of the plain case, but without enable_on_exec perf
+# stat enables and disables the group itself, so the refusal has to come
+# before the open.
+refused '{user_time,cycles}' user_time -p $$
+
+# -C keeps the CPU map the user asked for.  With one CPU both the tool event
+# and the kernel event sit on it, so evlist__check_cpu_maps() has nothing to
+# split and the group reaches the check.  An unqualified cycles expands into
+# one evsel per core PMU on a hybrid machine, and what a PMU does not cover
+# is dropped from the group before the check, so name the core PMU that
+# covers the CPU and take the CPU from that PMU's own CPUs.
+core_pmu=
+core_cpu=
+pmu_cpus_files=0
+for f in /sys/bus/event_source/devices/*/cpus; do
+  [ -r "${f}" ] || continue
+  pmu_cpus_files=$((pmu_cpus_files + 1))
+  cpu=$(awk -v pmu="$(cat "${f}")" \
+           -v online="$(cat /sys/devices/system/cpu/online 2>/dev/null)" '
+         function add(set, spec,   parts, n, i, range, lo, hi, c) {
+           n = split(spec, parts, ",")
+           for (i = 1; i <= n; i++) {
+             if (split(parts[i], range, "-") == 2) {
+               lo = range[1] + 0
+               hi = range[2] + 0
+               for (c = lo; c <= hi; c++)
+                 set[c] = 1
+             } else if (parts[i] ~ /^[0-9]+$/) {
+               set[parts[i] + 0] = 1
+             }
+           }
+         }
+         BEGIN {
+           add(pmumask, pmu)
+           add(onlmask, online)
+           for (c in pmumask)
+             if ((c in onlmask) && (!found || c + 0 < low)) {
+               low = c + 0
+               found = 1
+             }
+           if (found)
+             print low
+         }')
+  [ -n "${cpu}" ] || continue
+  core_pmu=$(basename "$(dirname "${f}")")
+  core_cpu=${cpu}
+  break
+done
+
+if [ -n "${core_cpu}" ]; then
+  refused "{duration_time,${core_pmu}/cycles/}" duration_time -C "${core_cpu}"
+elif [ "${pmu_cpus_files}" = 0 ]; then
+  # A single core PMU has no cpus file and covers every online CPU, so an
+  # unqualified event keeps the user's CPU map and reaches the check.
+  cpu=$(awk -F'[-,]' '{print $1; exit}' /sys/devices/system/cpu/online 2>/dev/null)
+  if [ -n "${cpu}" ]; then
+    refused '{duration_time,cycles}' duration_time -C "${cpu}"
+  else
+    echo "No online CPU found, cannot test -C  [Skipped]"
+    skipped=$((skipped + 1))
+  fi
+else
+  echo "No core PMU covers an online CPU, cannot test -C  [Skipped]"
+  skipped=$((skipped + 1))
+fi
+
+# evlist__check_cpu_maps() may take duration_time out of this group (it is
+# read on one CPU only), which leaves cycles and user_time apart in the
+# evlist; the tool event has to be found anyway.  On a machine with one
+# CPU there is nothing to split, so either tool event can be the first.
+# Whether the group is refused or split depends on the machine, and the
+# test accepts both, but it must not reach the tool event through a
+# member with no descriptor either way.
+rc=0
+perf stat -a -e '{cycles,duration_time,user_time}' -o "${out}" -- true \
+  2> "${stderr}" || rc=$?
+if [ "${rc}" -ge 128 ]; then
+  echo "perf stat crashed on -a  [Failed]"
+  err=1
+elif [ "${rc}" -eq 0 ]; then
+  if [ "${syswide}" = 1 ] && [ "${kernel_events}" = 1 ]; then
+    # -a opens every evsel on the CPUs of its own PMU, so a hybrid machine
+    # does not leave a copy uncounted here the way a per-task run does.
+    if grep -q "<not supported>" "${out}"; then
+      echo "perf stat could not open an event on -a  [Failed]"
+      cat "${out}"
+      err=1
+    elif grep -q "<not counted>" "${out}"; then
+      echo "perf stat left an event uncounted on -a  [Failed]"
+      cat "${out}"
+      err=1
+    elif ! counted user_time; then
+      echo "perf stat dropped user_time from -a  [Failed]"
+      cat "${out}"
+      err=1
+    fi
+  else
+    echo "perf stat counted -a without full access  [Skipped]"
+    skipped=$((skipped + 1))
+  fi
+elif [ "${rc}" -eq 22 ]; then
+  if ! grep -qE "A tool event cannot be grouped with kernel events: (user_time|duration_time)" \
+      "${stderr}" ||
+     ! grep -q "Put it outside the braces" "${stderr}"; then
+    echo "perf stat refused -a without the full message  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+elif [ "${rc}" -ne 0 ]; then
+  echo "perf stat left -a with ${rc}  [Failed]"
+  cat "${stderr}"
+  err=1
+fi
+
+# A weak group led by a tool event.  The check leaves it to the weak group
+# handling, so the refusal here would be a regression: get_group_fd()
+# returning -2 for the tool leader is what fails with EINVAL and splits
+# the group, and nothing before the open may refuse it.  What the run must
+# not do either is crash on a member whose descriptor was freed.
+if [ "${syswide}" = 0 ]; then
+  echo "perf stat cannot use -a here, weak tool group case  [Skipped]"
+  skipped=$((skipped + 1))
+else
+  rc=0
+  perf stat -a -e '{user_time,cycles:k}:W' -o "${out}" -- true \
+    2> "${stderr}" || rc=$?
+  if [ "${rc}" -ge 128 ]; then
+    echo "perf stat crashed on a weak tool group under -a  [Failed]"
+    cat "${stderr}"
+    err=1
+  elif [ "${rc}" -eq 22 ]; then
+    echo "perf stat refused a weak group led by a tool event  [Failed]"
+    cat "${stderr}"
+    err=1
+  elif [ "${kernel_events}" = 1 ] && [ "${rc}" != 0 ]; then
+    echo "perf stat left a weak tool group under -a with ${rc}  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+fi
+
+# A retire-latency event is read by the TPEBS reader rather than opened with
+# perf_event_open(), so it keeps no descriptor even while it is a member of
+# the group.  A weak group led by a tool event is not split when such a
+# member fails to open, so the member stays in the group, and enabling or
+# disabling the group used to walk to it and dereference the NULL
+# descriptor.  -a and -p walk the group around the workload; a workload
+# that starts with enable_on_exec does not, so this case needs -a, and is
+# skipped where -a cannot be used.  A crash is the failure: the event needs
+# a PMU that reports retire latency, and the run is free to count nothing.
+if [ "${syswide}" = 0 ]; then
+  echo "perf stat cannot use -a here, retire-latency case  [Skipped]"
+  skipped=$((skipped + 1))
+else
+  rc=0
+  perf stat -a -e '{user_time,cycles:R}:W' -o "${out}" -- true \
+    2> "${stderr}" || rc=$?
+  if [ "${rc}" -ge 128 ]; then
+    echo "perf stat crashed on a retire-latency member in a tool group  [Failed]"
+    cat "${stderr}"
+    err=1
+  elif [ "${rc}" -eq 22 ]; then
+    echo "perf stat refused a retire-latency tool group  [Failed]"
+    cat "${stderr}"
+    err=1
+  elif [ "${rc}" -ne 0 ]; then
+    echo "perf stat left a retire-latency tool group with ${rc}  [Failed]"
+    cat "${stderr}"
+    err=1
+  elif ! counted user_time; then
+    echo "perf stat dropped user_time from a retire-latency tool group  [Failed]"
+    cat "${out}"
+    err=1
+  fi
+fi
+
+accepted '{user_time,system_time}' user_time system_time
+accepted '{duration_time,user_time}' duration_time user_time
+accepted '{user_time}' user_time
+accepted '{system_time,cycles}:W' system_time cycles
+accepted '{duration_time,cycles}:W' duration_time cycles
+accepted '{cycles,instructions},duration_time' duration_time cycles instructions
+
+echo "Testing that a tool event on its own is accepted"
+if ! perf stat -e user_time -o "${out}" -- true; then
+  echo "perf stat rejected a tool event on its own  [Failed]"
+  err=1
+elif ! counted user_time; then
+  echo "perf stat did not print user_time  [Failed]"
+  cat "${out}"
+  err=1
+fi
+
+echo "Testing that the default events still work"
+rc=0
+perf stat -o "${out}" -- true 2> "${stderr}" || rc=$?
+if [ "${rc}" != 0 ]; then
+  echo "perf stat failed on default events (${rc})  [Failed]"
+  cat "${stderr}"
+  err=1
+fi
+
+cleanup
+
+if [ "${err}" = 0 ] && [ "${skipped}" -gt 0 ]; then
+  echo "perf stat tool event group test [Success] (${skipped} skipped)"
+elif [ "${err}" = 0 ]; then
+  echo "perf stat tool event group test [Success]"
+else
+  echo "perf stat tool event group test [Failed]"
+fi
+
+exit "${err}"
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..555904141baa 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -1922,7 +1922,22 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 				 * group leader. We must manually enable them in
 				 * userspace.
 				 */
-				int mem_err = evsel__enable_cpu(member, cpu_map_idx);
+				int mem_err;
+
+				/*
+				 * A member the kernel never opened keeps no
+				 * descriptor, and one whose open failed has
+				 * had it freed.  A weak group led by a tool
+				 * event is not split when such a member
+				 * fails, so it is still in the group here:
+				 * there is nothing to enable for it, and
+				 * passing its NULL descriptor to the ioctl
+				 * would dereference it.
+				 */
+				if (!member->core.fd)
+					continue;
+
+				mem_err = evsel__enable_cpu(member, cpu_map_idx);
 
 				if (mem_err)
 					return mem_err;
@@ -1957,10 +1972,20 @@ int evsel__enable(struct evsel *evsel)
 				 * group leader. We must manually enable them in
 				 * userspace.
 				 */
-				int mem_err = evsel__enable(member);
+				int mem_err;
 
-				if (mem_err)
-					return mem_err;
+				/*
+				 * A member with no descriptor was never
+				 * opened, or its open failed and freed
+				 * one.  It has nothing to enable, and its
+				 * flag is updated with the rest below.
+				 */
+				if (member->core.fd) {
+					mem_err = evsel__enable(member);
+
+					if (mem_err)
+						return mem_err;
+				}
 			}
 			member->disabled = false;
 		}
@@ -1991,7 +2016,19 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 				 * kernel when disabling the group leader. We must
 				 * manually disable them in userspace.
 				 */
-				int mem_err = evsel__disable_cpu(member, cpu_map_idx);
+				int mem_err;
+
+				/*
+				 * A member with no descriptor was never
+				 * opened, or its open failed and freed
+				 * one.  A weak group led by a tool event
+				 * keeps such a member, so there is
+				 * nothing to disable for it here.
+				 */
+				if (!member->core.fd)
+					continue;
+
+				mem_err = evsel__disable_cpu(member, cpu_map_idx);
 
 				if (mem_err)
 					return mem_err;
@@ -2031,10 +2068,20 @@ int evsel__disable(struct evsel *evsel)
 				 * kernel when disabling the group leader. We must
 				 * manually disable them in userspace.
 				 */
-				int mem_err = evsel__disable(member);
+				int mem_err;
 
-				if (mem_err)
-					return mem_err;
+				/*
+				 * A member with no descriptor was never
+				 * opened, or its open failed and freed
+				 * one.  It has nothing to disable, and its
+				 * flag is updated with the rest below.
+				 */
+				if (member->core.fd) {
+					mem_err = evsel__disable(member);
+
+					if (mem_err)
+						return mem_err;
+				}
 			}
 			member->disabled = true;
 		}
@@ -2371,23 +2418,52 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 		return -1;
 
 	/*
-	 * Leader must be already processed/open,
-	 * if not it's a bug.
+	 * Leader must already be processed/open, unless it is one of the
+	 * events perf reads itself: a tool event keeps a procfs descriptor
+	 * or none, and a retire-latency event keeps none.  Both are refused
+	 * below rather than treated as a bug.
 	 */
-	BUG_ON(!leader->core.fd);
-
 	cpu_map_idx = evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_idx);
 	if (cpu_map_idx == -1)
 		return -1;
 
+	if (evsel__is_non_perf_event_open_pmu(leader)) {
+		/*
+		 * A tool event has no perf_event_open() descriptor, or has
+		 * only a procfs one (user_time, system_time); hwmon keeps a
+		 * sysfs one and drm keeps none.  None of them can be a group
+		 * fd for the members.  builtin-stat.c decides on the weak
+		 * group split from errno.
+		 */
+		errno = EINVAL;
+		return -2;
+	}
+	/*
+	 * A leader that was never opened, or whose open freed its
+	 * descriptor, has no group fd to hand out.  A retire-latency
+	 * leader is read by the TPEBS reader rather than opened, and a
+	 * weak group keeps it, so report it the way the open loop
+	 * expects instead of reading the NULL array.
+	 */
+	if (!leader->core.fd) {
+		errno = EINVAL;
+		return -2;
+	}
+
 	fd = FD(leader, cpu_map_idx, thread);
 	BUG_ON(fd == -1 && leader->supported);
 
 	/*
 	 * When the leader has been skipped, return -2 to distinguish from no
-	 * group leader case.
+	 * group leader case.  Keep the leader's errno: a strong group that
+	 * failed with EACCES has to keep reporting the perf_event_paranoid
+	 * diagnostic, and a weak group whose leader was skipped is not split
+	 * by an open that never ran.
 	 */
-	return fd == -1 ? -2 : fd;
+	if (fd == -1)
+		return -2;
+
+	return fd;
 }
 
 static void evsel__remove_fd(struct evsel *pos, int nr_cpus, int nr_threads, int thread_idx)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

