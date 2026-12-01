Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107734;
	b=3ekZKj269OokoPaeDEni7dhD51jftbhFphaRzabV9JMnFhpfnnWHH/Hoi4Zx5Gd22xtC
	 iko5Jba6kdhQRIzWD0Vi65Wxo/Gioy9SxWYEVxtC+aiLG6M8ZAFLXxRB2Y9/Z63mi2s7p
	 vu22U4GIGjJGzrmFgOhdksLfFOFjHiBvMXEsj6OrCBqSsMLOAEvr2LS+tlsDDXwCF61KH
	 NEdji82ZHjAtT8FC83l3kczbJ4t9Rrqwne+zmwVp9JJZOsgvq2Bc1b1kfGPSS8ueicdF3
	 kD9ScKwzfGsz3EMITJSuYmT8GmsS2dIyCsEnCmU8KFNcXzEbd2Wy8RE3SsqriKFd0tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MzuaGxPeamfcdFhUV2mQB40zMc0WEVAWiuS53tcLVhg=;
	b=o0dC+L5GfvSIqO8CdfyjruoQtM80+L1tKUu0CpIHzQ2NH7l6eudAs/1RzsESgP1EeUyR
	 3b3x8zuTAVt9sGuvU0Goj4FvupnMToFymqm0NA2cb/eo5bW8WC9MYkPMKRXQdw7ZSAKkp
	 V6jjOGAbi6HVOmg9Y+fjZPHAh48FSpdn9HGPsn3jdSilJSGBeq3Nh+LqNEKbQ368PsSTM
	 ww/08g3d7MZaJSue6jmc/7jXKo5N7BJ1rSFoKfDT9hKfojNOIulItnKRUbe7Sve+rC0QR
	 vivwcj8P0EHw85qzzgmetd6JM7MiVTTXPhVExO4Ui+weNbI168woddJ07y4kt80BiIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XN8sadLq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2F5606A337
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 06:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2F5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XN8sadLq
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55be673e029so2621491cf.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:48:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107726; cv=none;
        d=google.com; s=arc-20260327;
        b=JROqwzoc+SWIppRviUPEtUVZfuLX9RlPLVYy7aFyeLkEAVyprIGFWpvGnDrZ8KpytI
         8onPU5fwkYALLBpV6ogaXGVqF/eFRSZa/EdJH0PW2jQChru+PSCn7GH5mcV5CCmQSHiZ
         4gQF+uw8pJmU6MQ8tRQ7OHevW38w4NY2TxHrTn+JWhiyvjqJfGFOlMR/uegZtvyYhE9D
         NPYtyXVuggGvz8JqVVGowD3X+AEsEglBTN2J8NcWi73rZSQCpIy3NEd+Hm9FlBCRpdkk
         nVf6fEzT4xSHHCmupjV7N+NImoHSEiNhd4Vg7178mYJQk/yYi+mDoLrccrY5U7JHPSvE
         NqFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MzuaGxPeamfcdFhUV2mQB40zMc0WEVAWiuS53tcLVhg=;
        fh=L/Am+SqHftp742XheCjEbVsrK8nVnx5soml//hGbblo=;
        b=n3hIj9RyR3TbOlVOmyim8MeuCKSUAM8WopHdPumdal3uWMLjT5vABEcFimI2Tk9PJA
         kNay1Di8hkOaX++171DWIYE8RSJCJXIuLPSMntPCg5l/4zc+hT8v3u2rytgJaAf1X8xg
         f0oMOiZfHw4X6/JIfXv56aLC+IPYiZMitAsT/D8g514NYqfaJkAkpE/WAI7g1y8ht2wT
         k6ZqRVn1gsZ6snHDvJcykjHoRmoL3dtBEbCkDHIouXjI6NmBWEPDclIJ7mc3wsK/Ai0g
         Ccqn4iKzm7NIkE6gT8GZlXJg4upl6g+eGc1cYR4UEHkhNAmSynTIAhrHe2rqdpvhIbTD
         sOvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796107726; x=1796712526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzuaGxPeamfcdFhUV2mQB40zMc0WEVAWiuS53tcLVhg=;
        b=XN8sadLqlvIRPKZEoViodGSlIhFJpq04ICVOJtAIO6H4OueEfPMu4fV7T00vyZLAJT
         8W0/ZIDkBIJ7FiHcwU//e8NYy26rSOrZ8krJNxmADhXuPC8cTtGjy/o35L1NiIu+v90l
         4XYGj2tq7j5hGjzttj7vZF4lvvH22765apW3TEKCHo5TNNBQtyrwTAXD3IOb46sfbeH5
         rjqN+/q4VQbrci446LFt/Rvqo/5G9KArL4Gu90QK5IJZu5hjGkKff1XgmSL1VMfYiYHN
         1uQVLYrhxAR3hVIViHLFSpR/a9tyHZEjUy9CAI/6muKmKADUuJeMhzIfvUN8IOrjmJ1r
         iszg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107726; x=1796712526;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzuaGxPeamfcdFhUV2mQB40zMc0WEVAWiuS53tcLVhg=;
        b=FBbFVUIpq/Y/BuCoxoHs3lj3JebyLndOdvvRqxlNWBQqVmN8Va3UnrrQuMdeBCOrHP
         WMEYkEC+9+TIU9FwpZvZ9hG9q0z1CRSHDPjjJnaVJcRxSv8OWlZKttssbtGGKqHWad2h
         4czmIWzg+/PwAUbqdAjzdaweptf5f93CjmHDA3PqGOIP0lwe3FgkQfJFYw7/uWv1iLiK
         XkuyHL7E0uDnyLlDstqLtBzruH7p3Lw9mbZP4cyhYfP3fOQjsfMe3J6c/0Dx0S7phXTo
         P09Mf92il9Ps/Bu2mZA55JCxXLtCFgg+qf7cV2ZlmSSjMcLl4JdmXkb1OCfi4zc5LLxj
         uFEw==
X-Gm-Message-State: APuU4Z+V/Lez+iBslroNpHluYGQs77X6FUqwicBRjHLv8em4rwq9CqT5
	JdVzW6qz9iClgaplKNoFB96NHSdI0dadmJHcnKnDSJ9NCK3kkaKwWjEfELfOj+rgmd1zugkymFu
	00EqvNm8DgOpK4iboqrTRb4/WdNp3twyjUjA/7vikRO2MpDHr5Kj4HT6zH78=
X-Gm-Gg: AZFdTZeU2duK/CoIyMS7Ra1+Es5n08w1QTFpP+8qUc5WBI6DvPIWsotrVECssP4QMVl
	DUmgzwqUBDfd9TQnHZrpXpl/rWFnvMvMm744azMzl0/emRZ66wL4fHP5Z2mItkNEvXuXlNU54RI
	tIfLfPSqVqjo3Icbk473h0UEeY4/hshMH8ipTEIAL434n3oaENrJFZvOdsMAGlYcxHCUIWodwET
	wiidO92bGZmyVu7neR8pl3oVRsjG3/4tsgU1EUETz25saYhYxP8ZK/AwYA2xTEOEplQuBaE9xeJ
	lQET5e7kHo93Vg2SD11LAIr/otF+MN8bWVXNmWK7YJuh4w6vCtSu30Vrcjnrz2aszSd+IKO/tEB
	HKfRZAi8MxBvAbHZkRiWMBfl8Xv3qAUP+TX/S
X-Received: by 2002:a05:622a:5817:b0:536:78de:775f with SMTP id
 d75a77b69052e-55d8909c85amr170579211cf.15.1796107725314; Mon, 30 Nov 2026
 22:48:45 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125175450.2373258-1-takano32@gmail.com> <20261125222725.2554455-1-takano32@gmail.com>
In-Reply-To: <20261125222725.2554455-1-takano32@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 30 Nov 2026 22:48:33 -0800
X-Gm-Features: Aa3M54q613Xnk2OUd83mLv4OsS8PFE7EjCNmkg0qDQXkVPnUOzuUAPf-CPblrgA
Message-ID: <CAP-5=fVhXzO7TrPmzirS1dojWBupGfeGJOGiG9uytA3HjB+qww@mail.gmail.com>
Subject: Re: [PATCH v9] perf stat: Refuse a group mixing tool and kernel events
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: linux-perf-users@vger.kernel.org, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 2:27=E2=80=AFPM TAKANO Mitsuhiro <takano32@gmail.co=
m> wrote:
>
> A tool event has no kernel counterpart: user_time and system_time read
> /proc/stat, or /proc/<pid>/stat for a workload, and duration_time keeps
> its value in perf itself.  perf-list(1) says events from different PMUs
> cannot be grouped except for some software events, and the tool PMU count=
s
> as software, so a tool event stays in the group the user wrote.

Hi Takano,

Thanks for working through all the edge cases in v9 (including hwmon,
drm, and retire-latency). I agree that refusing groups mixing tool /
non-perf_event_open events with kernel events is the right direction,
as those braces cannot have meaningful group semantics.

I tested v9 (built with DEBUG=3D1) on a hybrid Intel x86 machine
(cpu_atom + cpu_core, perf_event_paranoid=3D2) with hwmon PMUs present:
- tests/shell/stat+tool_group.sh passes cleanly (5 skipped as expected
  for hybrid / paranoid=3D2).
- Strong groups mixing hwmon and cpu-clock
  ('-e "{hwmon_coretemp/temp1/,cpu-clock}"' and
   '-C 0 -e "{cpu-clock,hwmon_coretemp/temp1/}"') are refused with
  exit 22 and the expected message.
- Weak groups led by hwmon ('-e "{hwmon_coretemp/temp1/,cpu-clock}:W"')
  split and count both events cleanly without hitting BUG_ON().

Two things I noticed during review and testing:

> The parser splits it from another software PMU's event, such as cpu-clock=
,
> and evlist__check_cpu_maps() removes members whose CPUs do not match the
> leader under -a or -C.  What is left is a group that cannot be counted.
>
> Before this change, with user_time or system_time as the leader,
> get_group_fd() handed the procfs descriptor to the members and the kernel
> rejected each with EBADF.  With duration_time as the leader there was no
> descriptor, so the members got -2 and failed with EINVAL, "broken group
> leader" appearing only in the debug log.  A DEBUG=3D1 build asserted in t=
he
> BUG_ON(fd =3D=3D -1 && leader->supported) below first, and the early retu=
rns
> above now make that BUG_ON unreachable on these paths.  Either way perf
> stat printed the tool event and "<not supported>" for the rest of the
> group:
>
>   $ perf stat -e '{user_time,cycles}' -- sleep 0.05
>                    0      user_time
>      <not supported>      cycles
>
> Before this change too, with a kernel event as the leader, the members di=
d
> open, but the group read failed with ENOSPC.  perf sized the buffer for
> leader->core.nr_members entries, which included the tool event, while the
> kernel filled in one entry fewer; readn() then asked for the remainder
> with a count below the kernel's read_size, so the rest of the group came
> out as "<not counted>".  That was the shape of
> -e '{cycles,instructions,duration_time}', which had not been counted sinc=
e
> commit 6828d6929b76 ("perf evsel: Refactor tool events").
>
> Counting such a group means moving the leader to a kernel event and
> letting the group read skip the tool members; that is left to a separate
> series.  Splitting the tool event out and warning, as
> evlist__check_cpu_maps() does, would let the kernel events count, but the
> tool event would lose the group's window and the warning is easy to miss
> in a script.  The braces are the user's explicit request, so perf stat
> should not quietly reinterpret them.  Ian's "perf pmu: Don't treat tool
> PMU as a kernel software PMU for event grouping" splits it in the parser
> and this check then has nothing to refuse; Hang's patch opens the members
> with group_fd =3D -1 instead, which this check preempts.  Only one of the
> three should be applied.
>
> Refuse the group before the workload is started:
>
>   A tool event cannot be grouped with kernel events: user_time
>
> That is followed by "Put it outside the braces", as in
> -e '{cycles,instructions},duration_time'.  perf stat used to leave the re=
st
> of the group uncounted and exit 0; it now exits 22.  Namhyung Kim preferr=
ed
> the refusal to counting the events one by one.  A leader whose fd array i=
s
> NULL is no longer a bug: BUG_ON(!leader->core.fd) is gone, and a leader
> that has no perf_event_open() descriptor, such as a tool event, a hwmon o=
r
> drm event, or a retire-latency event, returns -2 before the array is read=
.
>
> A group of tool events only is accepted, as before.  A weak group led by =
a
> tool event is left to the weak group handling, which splits it in the ope=
n
> loop: get_group_fd() reports that no kernel group can hang off a tool
> event, and the loop splits on EINVAL before any member is enabled.  Any
> other weak group that mixes them is refused like a strong one.
>
> The check itself asked evsel__is_tool() only, so an hwmon or drm event
> went through.  Those PMUs are not opened with perf_event_open() either:
> hwmon reads a sysfs file and drm reads /proc/<pid>/fdinfo, so the group
> fails the same two ways.  The parser does not split
> -e '{cpu-clock,hwmon_x}' because the software side adopts the other PMU's
> name, and with the hwmon event as the leader get_group_fd() returns -2,
> leaving the members "<not supported>"; with cpu-clock as the leader the
> members open, the kernel fills one entry fewer than
> leader->core.nr_members, and the rest comes out as "<not counted>".  The
> check now uses the same predicate as get_group_fd(),
> evsel__is_non_perf_event_open_pmu(), and says which kind of event it
> found, so the message is not a lie for hwmon or drm.
>
> Sashiko's review of v5 found that the split was skipped for a leader that
> is a tool event but still has an fd.  user_time and system_time do have
> one, a procfs descriptor, so fd =3D=3D -1 was false and that descriptor w=
as
> handed to perf_event_open() as group_fd.  Under -a with
> perf_event_paranoid > 1 the member cycles:k failed with EACCES, which is
> not a split condition, so it stayed in the group while its fd array was
> freed; enabling the group then dereferenced NULL:
>
>   $ perf stat -a -e '{user_time,cycles:k}:W' -- true
>   Segmentation fault
>
> get_group_fd() now returns -2 for any leader perf does not open with
> perf_event_open(), with or without an fd: a tool event keeps a procfs one
> or none, hwmon keeps a sysfs one, drm keeps none, and none of them can be=
 a
> group_fd for the members.  The same change gives every -2 it returns an
> errno, so a weak group whose leader was skipped is split as well, rather
> than keep members that then have no fd to enable.
>
> Where the core PMU covers only part of the CPUs (hybrid x86, big.LITTLE
> arm64), evlist__check_cpu_maps() takes the tool event out first under -a,
> so no mixed group is left to refuse.  Sashiko's review of v4 had already
> raised this, together with the NULL dereference that the get_group_fd()
> change above prevents.
>
> The test no longer requires cycles to be printed when no hardware cycles
> event can be counted: the evsel falls back to task-clock or is renamed,
> and the group output is still checked.  A weak group led by a tool event
> under -a is now run as well, so the crash above stays fixed.
>
> Sashiko's review of v6 found that a weak group led by a tool event is not
> split when the member that keeps no descriptor is a retire-latency event:
> evsel__open_cpu() returns from evsel__tpebs_open() without a descriptor a=
nd
> without asking for the group fd, so the member keeps core.fd =3D=3D NULL =
and
> stays in the group.  Enabling the leader walked into it, and so did
> disabling it, which -a and -p always do around the workload:
> evsel__enable_cpu() and evsel__disable_cpu() now skip a member whose fd
> array is NULL, and the guard is on evsel__enable() and evsel__disable() t=
oo
> so that the next caller of those does not have to rediscover it.
>
> get_group_fd() returns -2 for a retire-latency leader as it does for a to=
ol
> leader, instead of reading the NULL fd array.
>
> The test's "<not counted>" check was too strict on a hybrid machine: an
> unqualified cycles expands into one evsel per core PMU, a per-task run us=
es
> one core type only, and the other PMU prints "<not counted>".  The test n=
ow
> skips a group that counted at least one event and fails one that counted
> nothing, which is the regression it is for.  The retire-latency case runs
> under -a, without which the workload starts with enable_on_exec and the
> group is never enabled or disabled here.
>
> The code, the test, the man page and this message were written with
> Hermes Agent (deepseek-v4.1-flash); I reviewed the result, built perf, an=
d
> ran tools/perf/tests/shell/stat+tool_group.sh and checkpatch.pl --strict.
> The -a segmentation fault above was reproduced here before the guard;
> with the guard the command exits 0 and prints <not supported> for cycles:=
k.
> The EBADF and the group-read failure were not re-observed: kernel events
> cannot be opened here (perf_event_paranoid=3D4).  The hybrid skip was
> not exercised: this machine is not hybrid.  The retire-latency group runs
> here without crashing, but this machine has no PMU that reports retire
> latency, so the member is read as zero rather than measured.  The hwmon
> and drm paths were read, not run: this machine has neither PMU, and the
> test covers tool events only.
>
> Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/sashiko-outbox-227849@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-231330@kernel.org/
> Link: https://lore.kernel.org/all/sashiko-outbox-232396@kernel.org/
> Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98=
c51@gmail.com/
> Suggested-by: Namhyung Kim <namhyung@kernel.org>
> Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
> Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
> Cc: Ian Rogers <irogers@google.com>
> Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.=
com/
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
> ---
> v9: Sashiko showed that the hwmon case could never run.  perf builds
>     hwmon PMUs in userspace from /sys/class/hwmon, so
>     /sys/bus/event_source/devices/hwmon_* does not exist and the case was
>     skipped everywhere; and even a PMU found that way is not selectable
>     by its bare name, so the group failed in the parser rather than in
>     check_unopened_in_group().  The test now covers tool events only,
>     and the message says so instead of claiming the hwmon case runs
>     where a PMU is present.
>
>     The hwmon and drm paths are still read, not run: this machine has
>     neither PMU.
>
>  tools/perf/Documentation/perf-stat.txt    |  19 ++
>  tools/perf/builtin-stat.c                 |  76 ++++++
>  tools/perf/tests/shell/stat+tool_group.sh | 305 ++++++++++++++++++++++
>  tools/perf/util/evsel.c                   | 104 +++++++-
>  4 files changed, 490 insertions(+), 14 deletions(-)
>  create mode 100755 tools/perf/tests/shell/stat+tool_group.sh
>
> diff --git a/tools/perf/Documentation/perf-stat.txt b/tools/perf/Document=
ation/perf-stat.txt
> index 8ea17da89976..02de7a91d846 100644
> --- a/tools/perf/Documentation/perf-stat.txt
> +++ b/tools/perf/Documentation/perf-stat.txt
> @@ -65,6 +65,25 @@ report::
>         Multiple PMU instances are typical for uncore PMUs, so the prefix
>         'uncore_' is also ignored when performing this match.
>
> +       Tool events such as duration_time and user_time are read by perf
> +       itself and have no event in the kernel; an hwmon event reads a
> +       sysfs file and a drm event reads /proc/<pid>/fdinfo.  None of
> +       them is opened with perf_event_open.  A group of such an event
> +       and an event from a different software PMU, such as cpu-clock,
> +       is split by the parser, which warns that events were regrouped;

Is this sentence accurate for hwmon and drm? Unlike the tool PMU,
perf_pmu__is_software() returns false for hwmon and drm, so as noted
in the commit message, the parser does not split '{cpu-clock,hwmon_x}'
(the software event adopts the hwmon/drm PMU name) and
check_unopened_in_group() refuses it instead. Saying "A group of a
tool event and an event from a different software PMU..." would match
the actual behavior.

> +       -a and -C split a group whose members do not share the CPUs of
> +       the leader in the same way.  A group that is not split and mixes
> +       such an event with an event the kernel opens is refused, as in
> +       -e '{user_time,cycles}', instead of printing the event and
> +       leaving the rest of the group uncounted.  Put it outside the
> +       braces instead, as in -e '{cycles,instructions},duration_time'.
> +       A group of tool events only is accepted.  A weak group (:W) led
> +       by such an event is left to the weak group handling, which
> +       splits it when a member fails to open with EINVAL or EBADF; a
> +       member perf stat does not open itself, such as a retire-latency
> +       event, keeps no descriptor and is skipped when the group is
> +       enabled or disabled.  Any other weak group that mixes them is
> +       refused like a strong group.
>
>  -i::
>  --no-inherit::
> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef4..4fa3958c4cf3 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,77 @@ static int parse_tpebs_mode(const struct option *o=
pt, const char *str,
>  }
>  #endif // HAVE_ARCH_X86_64_SUPPORT
>
> +/*
> + * An event perf does not open with perf_event_open has no event in the
> + * kernel: a tool event like user_time is read from a file such as
> + * /proc/stat or computed in perf itself, hwmon reads a sysfs file, and
> + * drm reads /proc/<pid>/fdinfo.  A group that mixes one with an event
> + * the kernel opens cannot be counted.  get_group_fd() has no group fd t=
o
> + * hand to the members when the leader is such an event, so the members
> + * cannot be in a kernel group with it; with a kernel event as the leade=
r
> + * the members do open, but the group read is rejected as the kernel
> + * knows only the members it opened.  perf stat used to leave the rest o=
f
> + * the group uncounted in both cases, when the CPU maps had not split th=
e
> + * group first; refuse the group instead.  A group with no event the
> + * kernel opens is left alone, as perf reads each event in it.  A weak
> + * group led by such an event is left to the weak group handling in the
> + * open loop, which splits it when a member fails to open; any other wea=
k
> + * group is refused like a strong one.
> + */
> +static int check_unopened_in_group(struct evlist *evlist)
> +{
> +       struct evsel *leader, *evsel;
> +
> +       evlist__for_each_entry(evlist, leader) {
> +               struct evsel *unopened =3D NULL;
> +               bool has_kernel =3D false, weak =3D false;
> +
> +               if (!evsel__is_group_leader(leader) || leader->core.nr_me=
mbers < 2)
> +                       continue;
> +
> +               /*
> +                * The members of a group are not necessarily adjacent in=
 the
> +                * evlist: evlist__check_cpu_maps() makes a removed membe=
r a
> +                * leader of its own without moving it.
> +                */
> +               evlist__for_each_entry(evlist, evsel) {
> +                       if (!evsel__has_leader(evsel, leader))
> +                               continue;
> +                       if (evsel__is_non_perf_event_open_pmu(evsel)) {
> +                               if (!unopened)
> +                                       unopened =3D evsel;
> +                       } else {
> +                               has_kernel =3D true;
> +                       }
> +                       weak |=3D evsel->weak_group;
> +               }
> +
> +               if (!unopened || !has_kernel)
> +                       continue;
> +
> +               /*
> +                * A weak group led by an event perf does not open is lef=
t to
> +                * the weak group handling in the open loop: get_group_fd=
()
> +                * returns -2 for such a leader, the open fails with EINV=
AL,
> +                * and that is what splits the group.  Any other weak gro=
up
> +                * does not get that far, so it is refused like a strong =
one.
> +                */
> +               if (weak && evsel__is_non_perf_event_open_pmu(leader))
> +                       continue;
> +
> +               if (evsel__is_tool(unopened)) {
> +                       pr_err("A tool event cannot be grouped with kerne=
l events: %s\n",
> +                              evsel__name(unopened));
> +               } else {
> +                       pr_err("An event perf does not open cannot be gro=
uped with kernel events: %s\n",
> +                              evsel__name(unopened));
> +               }
> +               pr_err("Put it outside the braces, as in -e '{cycles,inst=
ructions},duration_time'.\n");
> +               return -EINVAL;
> +       }
> +       return 0;
> +}
> +
>  int cmd_stat(int argc, const char **argv)
>  {
>         struct opt_aggr_mode opt_mode =3D {};
> @@ -2947,6 +3018,11 @@ int cmd_stat(int argc, const char **argv)
>
>         evlist__check_cpu_maps(evsel_list);
>
> +       if (check_unopened_in_group(evsel_list)) {
> +               status =3D -EINVAL;
> +               goto out;
> +       }
> +
>         /*
>          * Initialize thread_map with comm names,
>          * so we could print it out on output.
> diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests=
/shell/stat+tool_group.sh
> new file mode 100755
> index 000000000000..453570e416a8
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+tool_group.sh
> @@ -0,0 +1,305 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# perf stat tool events in an event group (no_mlock)
> +
> +set -e
> +export LC_ALL=3DC
> +
> +out=3D
> +stderr=3D
> +err=3D0
> +skipped=3D0
> +
> +cleanup() {
> +  rm -f "${out}" "${stderr}"
> +
> +  trap - EXIT TERM INT
> +}
> +
> +trap_cleanup() {
> +  echo "Unexpected signal in ${FUNCNAME[1]}"
> +  cleanup
> +  exit 1
> +}
> +trap trap_cleanup EXIT TERM INT
> +
> +out=3D$(mktemp /tmp/__perf_test.stat_tool_group.XXXXXX)
> +stderr=3D$(mktemp /tmp/__perf_test.stat_tool_group.XXXXXX)
> +
> +# A tool event has no event in the kernel: perf reads it from a file suc=
h
> +# as /proc/stat, or computes it in perf itself, so it cannot be counted =
in
> +# a group that is opened with perf_event_open().  Such a group used to
> +# print the tool event and leave the rest of the group uncounted, so per=
f
> +# stat has to say what is wrong instead.
> +
> +# Whether this kernel lets the user open a hardware event decides whethe=
r
> +# the accepted cases can show a measured value at all.  An event that is
> +# not supported prints a "<not supported>" line even when perf stat exit=
s 0.
> +kernel_events=3D1
> +if ! perf stat -e cycles -o "${out}" -- true 2> /dev/null ||
> +   grep -q "<not supported>" "${out}" ||
> +   ! grep -q "cycles" "${out}"; then
> +  kernel_events=3D0
> +fi
> +
> +# CPU-wide events need root or perf_event_paranoid <=3D 0, so -a can fai=
l even
> +# when a per-thread event works.
> +syswide=3D1
> +if ! perf stat -a -e cycles -o /dev/null -- true 2> /dev/null; then
> +  syswide=3D0
> +fi
> +
> +refused() {
> +  local group=3D"$1" tool=3D"$2" rc=3D0
> +  shift 2
> +
> +  echo "Testing that perf stat refuses ${group} $*"
> +  perf stat "$@" -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=
=3D$?
> +
> +  if [ "${rc}" =3D 0 ]; then
> +    echo "perf stat accepted ${group}  [Failed]"
> +    err=3D1
> +    return
> +  fi
> +  if [ "${rc}" !=3D 22 ]; then
> +    echo "perf stat failed with ${rc}, expected 22  [Failed]"
> +    cat "${stderr}"
> +    err=3D1
> +  fi
> +  if ! grep -qE "cannot be grouped with kernel events: (${tool})" \
> +      "${stderr}"; then
> +    echo "perf stat failed without naming ${tool}  [Failed]"
> +    cat "${stderr}"
> +    err=3D1
> +  fi
> +  if ! grep -q "Put it outside the braces" "${stderr}"; then
> +    echo "perf stat failed without saying how to write it  [Failed]"
> +    cat "${stderr}"
> +    err=3D1
> +  fi
> +}
> +
> +# The events named after the group have to show up in the output.
> +accepted() {
> +  local group=3D"$1" name rc=3D0
> +
> +  shift
> +  echo "Testing that perf stat accepts ${group}"
> +  perf stat -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=3D$?
> +
> +  if [ "${rc}" !=3D 0 ]; then
> +    cat "${stderr}"
> +    echo "perf stat failed for ${group} (${rc})  [Failed]"
> +    err=3D1
> +    return
> +  fi
> +  if grep -q "cannot be grouped with kernel events" "${stderr}"; then
> +    cat "${stderr}"
> +    echo "perf stat refused ${group}  [Failed]"
> +    err=3D1
> +    return
> +  fi
> +  for name in "$@"; do
> +    # When no hardware cycles event can be counted, cycles falls back to
> +    # task-clock and the evsel is renamed, so it need not appear.
> +    case "${name}" in
> +      cycles|cycles:*|instructions|instructions:*)
> +        [ "${kernel_events}" =3D 0 ] && continue ;;
> +    esac
> +    if ! grep -q -- "${name}" "${out}"; then
> +      echo "perf stat did not print ${name}  [Failed]"
> +      cat "${out}"
> +      err=3D1
> +    fi
> +  done
> +  if grep -q "<not supported>" "${out}"; then
> +    if [ "${kernel_events}" =3D 1 ]; then
> +      echo "perf stat could not open an event in ${group}  [Failed]"
> +      cat "${out}"
> +      err=3D1
> +    else
> +      paranoid=3D$(cat /proc/sys/kernel/perf_event_paranoid 2>/dev/null =
|| echo unknown)
> +      echo "perf stat could not open an event in ${group} (paranoid=3D${=
paranoid})  [Skipped]"
> +      skipped=3D$((skipped + 1))
> +    fi
> +  elif grep -q "<not counted>" "${out}"; then
> +    # A hybrid machine counts only the core type the task ran on, so an
> +    # unqualified cycles or instructions has one uncounted copy next to =
a
> +    # counted one.  That is the machine, not the group.  A group that
> +    # counted nothing at all is the regression this test is for, so coun=
t
> +    # only the numbered lines that are not the footer or a tool event.
> +    if [ "${kernel_events}" =3D 1 ] &&
> +       awk '$1 ~ /^[0-9][0-9,.]*$/ && $2 !=3D "seconds" &&
> +           $2 !~ /^(user_time|system_time|duration_time)/ { found =3D 1 =
}
> +           END { exit !found }' "${out}"; then
> +      echo "perf stat counted only one core type of ${group}  [Skipped]"
> +      skipped=3D$((skipped + 1))
> +    else
> +      echo "perf stat did not count an event in ${group}  [Failed]"
> +      cat "${out}"
> +      err=3D1
> +    fi
> +  fi
> +}
> +
> +# The tool event as the leader and as a member, a common group that puts
> +# the tool event last, and a weak group led by a kernel event, which is
> +# refused the same way.
> +refused '{user_time,cycles}' user_time
> +refused '{cycles,user_time}' user_time
> +refused '{duration_time,instructions}' duration_time
> +refused '{cycles,instructions,duration_time}' duration_time
> +refused '{cycles,user_time}:W' user_time
> +
> +# The tool event in the middle of a group, and the first of two tool
> +# events, which is the one the message names.
> +refused '{cycles,user_time,instructions}' user_time
> +refused '{user_time,system_time,cycles}' user_time
> +
> +# The leader is the event perf stat does not open: a retire-latency lead=
er
> +# keeps no fd array at all, and a strong group is refused before the ope=
n.
> +# On x86 the parser sorts the retire-latency event after the leader, so =
the
> +# case there checks that it counts as a kernel event either way.
> +refused '{cycles:R,user_time}' user_time
> +refused '{user_time,cycles:R}' user_time
> +
> +# -p keeps the any-CPU map of the plain case, but without enable_on_exec=
 perf
> +# stat enables and disables the group itself, so the refusal has to come
> +# before the open.
> +refused '{user_time,cycles}' user_time -p $$
> +
> +# evlist__check_cpu_maps() takes duration_time out of this group (it is
> +# read on one CPU only), which leaves cycles and user_time apart in the
> +# evlist; the tool event has to be found anyway.  On a machine with one
> +# CPU there is nothing to split, so either tool event can be the first.
> +# When a core PMU covers only part of the CPUs (hybrid x86, big.LITTLE
> +# arm64), -a gives the leader a subset of the CPUs and takes the tool
> +# event out of the group as well, which leaves no group to refuse.  The
> +# command is then counted instead of refused, and either way it must not
> +# reach the tool event through a member with no descriptor.
> +rc=3D0
> +perf stat -a -e '{cycles,duration_time,user_time}' -o "${out}" -- true \
> +  2> "${stderr}" || rc=3D$?
> +if [ "${rc}" -ge 128 ]; then
> +  echo "perf stat crashed on -a  [Failed]"
> +  err=3D1
> +elif [ "${rc}" -eq 0 ]; then
> +  if [ "${syswide}" =3D 1 ] && [ "${kernel_events}" =3D 1 ]; then
> +    # -a opens every evsel on the CPUs of its own PMU, so a hybrid machi=
ne
> +    # does not leave a copy uncounted here the way a per-task run does.
> +    if grep -q "<not supported>" "${out}"; then
> +      echo "perf stat could not open an event on -a  [Failed]"
> +      cat "${out}"
> +      err=3D1
> +    elif grep -q "<not counted>" "${out}"; then
> +      echo "perf stat left an event uncounted on -a  [Failed]"
> +      cat "${out}"
> +      err=3D1
> +    elif ! grep -q -- "user_time" "${out}"; then
> +      echo "perf stat dropped user_time from -a  [Failed]"
> +      cat "${out}"
> +      err=3D1
> +    fi
> +  else
> +    echo "perf stat counted -a without full access  [Skipped]"
> +    skipped=3D$((skipped + 1))
> +  fi
> +elif [ "${rc}" -eq 22 ]; then
> +  if ! grep -qE "A tool event cannot be grouped with kernel events: (use=
r_time|duration_time)" \
> +      "${stderr}" ||
> +     ! grep -q "Put it outside the braces" "${stderr}"; then
> +    echo "perf stat refused -a without the full message  [Failed]"
> +    cat "${stderr}"
> +    err=3D1
> +  fi
> +elif [ "${rc}" -ne 0 ]; then
> +  echo "perf stat left -a with ${rc}  [Failed]"
> +  cat "${stderr}"
> +  err=3D1
> +fi
> +
> +# A group of tool events only is read by perf itself, a single event in
> +# braces is not a group, a tool event outside the braces is not a member=
,
> +# and a weak group led by a tool event is split by the weak group
> +# handling.  The member of such a group must never be enabled through a
> +# descriptor that was freed; that used to crash under -a when the open o=
f
> +# the member failed outside the split conditions.
> +rc=3D0
> +perf stat -a -e '{user_time,cycles:k}:W' -o "${out}" -- true \
> +  2> "${stderr}" || rc=3D$?
> +if [ "${rc}" -ge 128 ]; then
> +  echo "perf stat crashed on a weak tool group under -a  [Failed]"
> +  err=3D1
> +elif [ "${rc}" -ne 0 ]; then
> +  echo "perf stat left a weak tool group under -a with ${rc}  [Failed]"
> +  cat "${stderr}"
> +  err=3D1
> +elif ! grep -q -- "user_time" "${out}"; then
> +  echo "perf stat dropped user_time from a weak tool group under -a  [Fa=
iled]"
> +  cat "${out}"
> +  err=3D1
> +fi
> +
> +# A retire-latency event is read by the TPEBS reader rather than opened =
with
> +# perf_event_open(), so it keeps no descriptor even while it is a member=
 of
> +# the group.  A weak group led by a tool event is not split when such a
> +# member fails to open, so the member stays in the group, and enabling o=
r
> +# disabling the group used to walk to it and dereference the NULL
> +# descriptor.  -a and -p walk the group around the workload; a workload
> +# that starts with enable_on_exec does not, so this case needs -a.  Only=
 a
> +# crash counts as a failure: the event needs a PMU that reports retire
> +# latency, and the run is otherwise free to succeed or to be refused.
> +rc=3D0
> +perf stat -a -e '{user_time,cycles:R}:W' -o "${out}" -- true \
> +  2> "${stderr}" || rc=3D$?
> +if [ "${rc}" -ge 128 ]; then
> +  echo "perf stat crashed on a retire-latency member in a tool group  [F=
ailed]"
> +  cat "${stderr}"
> +  err=3D1
> +elif [ "${rc}" -eq 0 ]; then
> +  if ! grep -q -- "user_time" "${out}"; then
> +    echo "perf stat dropped user_time from a retire-latency tool group  =
[Failed]"
> +    cat "${out}"
> +    err=3D1
> +  elif ! awk '$1 ~ /^[0-9][0-9,.]*$/ && $1 + 0 > 0 && $2 ~ /^cycles:R$/ =
{ found =3D 1 }
> +             END { exit !found }' "${out}"; then
> +    echo "perf stat read no retire latency here  [Skipped]"
> +    skipped=3D$((skipped + 1))
> +  fi
> +fi
> +
> +accepted '{user_time,system_time}' user_time system_time
> +accepted '{duration_time,user_time}' duration_time user_time
> +accepted '{user_time}' user_time
> +accepted '{cycles,instructions},duration_time' duration_time cycles inst=
ructions
> +accepted '{user_time,cycles}:W' user_time cycles
> +accepted '{system_time,cycles}:W' system_time cycles
> +accepted '{duration_time,cycles}:W' duration_time cycles
> +
> +echo "Testing that a tool event on its own is accepted"
> +if ! perf stat -e user_time -o "${out}" -- true; then
> +  echo "perf stat rejected a tool event on its own  [Failed]"
> +  err=3D1
> +elif ! grep -q "user_time" "${out}"; then
> +  echo "perf stat did not print user_time  [Failed]"
> +  cat "${out}"
> +  err=3D1
> +fi
> +
> +echo "Testing that the default events still work"
> +if ! perf stat -o "${out}" -- true; then
> +  echo "perf stat without -e failed  [Failed]"
> +  err=3D1
> +fi
> +
> +cleanup
> +
> +if [ "${err}" =3D 0 ] && [ "${skipped}" -gt 0 ]; then
> +  echo "perf stat tool event group test [Success] (${skipped} skipped)"
> +elif [ "${err}" =3D 0 ]; then
> +  echo "perf stat tool event group test [Success]"
> +else
> +  echo "perf stat tool event group test [Failed]"
> +fi
> +
> +exit "${err}"
> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f..86ce9c1e7bc3 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c
> @@ -1922,7 +1922,22 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu=
_map_idx)
>                                  * group leader. We must manually enable =
them in
>                                  * userspace.
>                                  */
> -                               int mem_err =3D evsel__enable_cpu(member,=
 cpu_map_idx);
> +                               int mem_err;
> +
> +                               /*
> +                                * A member the kernel never opened keeps=
 no
> +                                * descriptor, and one whose open failed =
has
> +                                * had it freed.  A weak group led by a t=
ool
> +                                * event is not split when such a member
> +                                * fails, so it is still in the group her=
e:
> +                                * there is nothing to enable for it, and
> +                                * passing its NULL descriptor to the ioc=
tl
> +                                * would dereference it.
> +                                */
> +                               if (!member->core.fd)
> +                                       continue;
> +
> +                               mem_err =3D evsel__enable_cpu(member, cpu=
_map_idx);
>
>                                 if (mem_err)
>                                         return mem_err;
> @@ -1957,10 +1972,20 @@ int evsel__enable(struct evsel *evsel)
>                                  * group leader. We must manually enable =
them in
>                                  * userspace.
>                                  */
> -                               int mem_err =3D evsel__enable(member);
> +                               int mem_err;
>
> -                               if (mem_err)
> -                                       return mem_err;
> +                               /*
> +                                * A member with no descriptor was never
> +                                * opened, or its open failed and freed
> +                                * one.  It has nothing to enable, and it=
s
> +                                * flag is updated with the rest below.
> +                                */
> +                               if (member->core.fd) {
> +                                       mem_err =3D evsel__enable(member)=
;
> +
> +                                       if (mem_err)
> +                                               return mem_err;
> +                               }
>                         }
>                         member->disabled =3D false;
>                 }
> @@ -1991,7 +2016,19 @@ int evsel__disable_cpu(struct evsel *evsel, int cp=
u_map_idx)
>                                  * kernel when disabling the group leader=
. We must
>                                  * manually disable them in userspace.
>                                  */
> -                               int mem_err =3D evsel__disable_cpu(member=
, cpu_map_idx);
> +                               int mem_err;
> +
> +                               /*
> +                                * A member with no descriptor was never
> +                                * opened, or its open failed and freed
> +                                * one.  A weak group led by a tool event
> +                                * keeps such a member, so there is
> +                                * nothing to disable for it here.
> +                                */
> +                               if (!member->core.fd)
> +                                       continue;
> +
> +                               mem_err =3D evsel__disable_cpu(member, cp=
u_map_idx);
>
>                                 if (mem_err)
>                                         return mem_err;
> @@ -2031,10 +2068,20 @@ int evsel__disable(struct evsel *evsel)
>                                  * kernel when disabling the group leader=
. We must
>                                  * manually disable them in userspace.
>                                  */
> -                               int mem_err =3D evsel__disable(member);
> +                               int mem_err;
>
> -                               if (mem_err)
> -                                       return mem_err;
> +                               /*
> +                                * A member with no descriptor was never
> +                                * opened, or its open failed and freed
> +                                * one.  It has nothing to disable, and i=
ts
> +                                * flag is updated with the rest below.
> +                                */
> +                               if (member->core.fd) {
> +                                       mem_err =3D evsel__disable(member=
);
> +
> +                                       if (mem_err)
> +                                               return mem_err;
> +                               }
>                         }
>                         member->disabled =3D true;
>                 }
> @@ -2371,23 +2418,52 @@ static int get_group_fd(struct evsel *evsel, int =
cpu_map_idx, int thread)
>                 return -1;
>
>         /*
> -        * Leader must be already processed/open,
> -        * if not it's a bug.
> +        * Leader must already be processed/open, unless it is one of the
> +        * events perf reads itself: a tool event keeps a procfs descript=
or
> +        * or none, and a retire-latency event keeps none.  Both are refu=
sed
> +        * below rather than treated as a bug.
>          */
> -       BUG_ON(!leader->core.fd);
> -
>         cpu_map_idx =3D evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_id=
x);
>         if (cpu_map_idx =3D=3D -1)
>                 return -1;
>
> +       if (evsel__is_non_perf_event_open_pmu(leader)) {
> +               /*
> +                * A tool event has no perf_event_open() descriptor, or h=
as
> +                * only a procfs one (user_time, system_time); hwmon keep=
s a
> +                * sysfs one and drm keeps none.  None of them can be a g=
roup
> +                * fd for the members.  builtin-stat.c decides on the wea=
k
> +                * group split from errno.
> +                */
> +               errno =3D EINVAL;
> +               return -2;
> +       }
> +       if (!leader->core.fd) {
> +               /*
> +                * A leader that was never opened, or whose open freed it=
s
> +                * descriptor, has no group fd to hand out.  A retire-lat=
ency
> +                * leader is read by the TPEBS reader rather than opened,=
 and
> +                * a weak group keeps it, so report it the way the open l=
oop
> +                * expects instead of reading the NULL array.
> +                */
> +               errno =3D EINVAL;
> +               return -2;
> +       }
> +
>         fd =3D FD(leader, cpu_map_idx, thread);
>         BUG_ON(fd =3D=3D -1 && leader->supported);
>
>         /*
>          * When the leader has been skipped, return -2 to distinguish fro=
m no
> -        * group leader case.
> +        * group leader case.  Set errno the same way the two refusals ab=
ove
> +        * do, so that the open loop splits the weak group for either.
>          */
> -       return fd =3D=3D -1 ? -2 : fd;
> +       if (fd =3D=3D -1) {
> +               errno =3D EINVAL;
> +               return -2;
> +       }

Does setting errno =3D EINVAL unconditionally here clobber the leader's
error for non-weak groups?

Testing unprivileged under kernel.perf_event_paranoid=3D2 with a strong
group whose leader fails with EACCES:

  $ perf stat -e '{cycles:k,instructions:k}' -- true

Before v9, the leader fails sys_perf_event_open() with EACCES,
get_group_fd() returns -2 without modifying errno, and
__run_perf_stat() reports the EACCES / perf_event_paranoid diagnostic.

With v9, the member hits if (fd =3D=3D -1) and sets errno =3D EINVAL, so
__run_perf_stat() overwrites open_err with EINVAL and prints:

  No supported events found.
  The sys_perf_event_open() syscall failed for event
(cpu_atom/cycles/k): Invalid argument

instead of the perf_event_paranoid message.

If the goal here is only to let __run_perf_stat() split a weak group
whose leader was skipped, guarding this with:

    if (fd =3D=3D -1) {
        if (evsel->weak_group)
            errno =3D EINVAL;
        return -2;
    }

should keep the weak-group split while preserving the leader's errno
for strong groups.

With those two tweaks, feel free to add:
Reviewed-by: Ian Rogers <irogers@google.com>
Tested-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> +
> +       return fd;
>  }
>
>  static void evsel__remove_fd(struct evsel *pos, int nr_cpus, int nr_thre=
ads, int thread_idx)
>
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> --
> 2.53.0
>
