Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668544;
	b=wKf8a7uak9J6VBDdE+CL01BXbZtM5lu19UlWfi8lAE+ERK7wqYDoJ2MNL38PashhCaZ4
	 W1kxtP3fCCxLvzrV0tBtZdrhLzz5M7ftRnzjTToTHhNMHsurSolfx0eZIJ7w/Z0SihEAt
	 8KOd1y1AK0ilJriUls5WC22dI0/7dp5TMcMYoP7hT9rBgbV6+sxdOPT44FRVxlhexOufm
	 sGXhw4w8TmqyDImI4JDAcNLWvysT1sj5nZfAzCKdv9rL6Y/YuEjWpyF1FCVRzmO782NnY
	 JF4KtDgRQaCcgAylyUxPhWD6Mgos7+TFqK9qz5w81bTa9VGBeysxl+q/+2Mio/Ju8EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668544;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9CO97efttgy57Gf1w/cyEU6Q/9qAzoRM7RQsCrOHwVQ=;
	b=0JXtMyMVfdhcszRtT/FFO5neLUMFu+Bk8ExOhVtEhGAd8lORb80jBPAEIhl2QFf1yIdD
	 XqKrUqzTiguwie8N37V+KjM/2pPu0NND/S8BrOzryszKqKx1WhhNr9xwHwkarqQi6JzUo
	 /iv1HuSi1MQU3x1q0fy3fIuZjS9EmINspK/HExHfH/HoUaeQh3Hl7GxNWq1Re5GwFetZZ
	 jPF61uT6AfpgbvXvWOxYAyLTDHKAAfU6f9E7faRxPsQyWlpey3NtAUTTQD6E0I7wcaggw
	 IUGzGvKFu9b46TkJfPAe/MSwSafI7+bnGiQ+se604JOezn33m6qgzchv2IaYopGw87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hn+2ep74;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0A1606A32F;
	Sat, 19 Dec 2026 08:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hn+2ep74
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9026E1F000D9;
	Sat, 19 Dec 2026 08:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668544;
	bh=9CO97efttgy57Gf1w/cyEU6Q/9qAzoRM7RQsCrOHwVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hn+2ep74MQeAjs+B8iFgtNqbMCKSSghPVFc7YcZtg0B8Ly0Q5Vddjt65sfGwpgeBa
	 HphqY44EkZ65/cin49+iUrB17Jxu3ts8DOfYnYSxqyqxDd2G8VsAYhXM3zyC1VQ98I
	 YUA6B2OfDY0VKu2zTUM/tcsecs7SFLrTx23X/cmzwnnBsEo0VRQNWf5yLkVI6Ny8fR
	 7xaLegK9/sX7UH4IT4+4i2EmpyFKzlOOyE0RTvqSoc82gcpKah9aORMIMEeX8sfRLm
	 GcYsQNJy2R/V9XhjAKWlxAMg6FLwT7aV7+lVI9H5l9NiyFovVlq9fH78CQa66p2rlk
	 NaBE54tvB3r5Q==
Date: Sat, 19 Dec 2026 00:22:20 -0800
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
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v32 0/3] perf stat: Refuse a group mixing tool and kernel
 events
Message-ID: <ayY-vHSsbZ9rlx0R@google.com>
References: <20261218181712.1685747-1-takano32@gmail.com>
 <20261219022742.2399117-1-takano32@gmail.com>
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
In-Reply-To: <20261219022742.2399117-1-takano32@gmail.com>

Hello,

On Sat, Dec 19, 2026 at 11:27:39AM +0900, TAKANO Mitsuhiro wrote:
> perf stat: Refuse a group mixing tool and kernel events
> 
> A tool event such as user_time or duration_time has no event in the
> kernel: perf reads it itself.  hwmon reads a sysfs file and drm reads
> /proc/<pid>/fdinfo, so none of them is opened with perf_event_open().
> A strong group that mixes one of them with an event perf opens cannot
> be counted, but perf stat printed the events and left part of the group
> uncounted; it stays a refusal now.  A weak group (:W) that mixes them
> is split so the events are counted separately.
> 
> This is a small series: the first patch lets get_group_fd() and the
> enable/disable paths handle an event without a descriptor, the second
> fixes a retry loop in perf record when a weak group leader was
> unlinked, and the third adds the perf stat check, its documentation
> and the shell test.
> 
> The text was written with the help of an LLM assistant (Hermes Agent);
> I reviewed it and am responsible for it.
> 
> v27 addresses the Sashiko review of v26: the perf stat check runs
> before evlist__create_maps() as well, so -C cannot drop an event before
> the check sees it; the group-fd helper sets EINVAL only for a leader
> that was supported; and perf record takes a skipped event out of its
> group so leader->nr_members stays right in HEADER_GROUP_DESC.
> 
> v28 addresses the Sashiko review of v27 and a four-way review of the
> first v28: the open error of a group leader is recorded in its evsel
> and handed back on the group_fd == -2 path, so a weak split no longer
> depends on ambient errno (the -1 of evsel__tpebs_open() is recorded as
> EIO), and the shell test guards its cpu probe from set -e.
> 
> Related work: Hang Zhengyang's "perf stat: Count kernel events in a
> group led by a tool" opens the members with group_fd = -1 under a tool
> leader, while this series refuses or splits such a group before the
> open loop; Ian Rogers' tool PMU changes touch the same code.
> 
> v29 addresses the Sashiko review of v28 and a four-way review of the
> first v29: __evlist__enable() and __evlist__disable() no longer skip
> entries without core.fd so the member walk runs for a leader without a
> descriptor, an event without a descriptor is a no-op before the tool PMU
> branch, the non-errno returns of evsel__tpebs_open() are normalised to
> -EIO (and tpebs_send_record_cmd() reports an unexpected ack as -EIO),
> and a failed group leader no longer marks the thread as bad in
> out_close.
> 
> v30 addresses the Sashiko review of v29: a failed group leader clears
> threads->err_thread in out_close instead of leaving a stale one behind,
> and the perf record commit names the commit that introduced the
> skippable removal path (Fixes: ee27476fa300).
> 
> v31 addresses the Sashiko review of v30 and a four-way review of the
> first v31: evsel__open_cpu() sets errno to -err when it returns a
> negative error, evlist__is_enabled() treats a supported retire-latency
> event without a descriptor array as open, and perf-stat.txt notes that
> the event parser already splits a group whose members resolve to
> different PMUs.
> 
> v32 addresses the Sashiko review of v31 and a four-way review of the
> first v32: evlist__is_enabled() also looks at the members of a leader
> that failed to open, and evsel__open_cpu() clears a stale
> threads->err_thread on entry.

Thanks a lot for your persistence.  But unfortunately it doesn't apply
to the latest perf-tools-next.  Can you please rebase?

  Applying: perf evsel: Handle a group leader without a descriptor
  Patch failed at 0001 perf evsel: Handle a group leader without a descriptor
  error: patch failed: tools/perf/util/intel-tpebs.c:308
  error: tools/perf/util/intel-tpebs.c: patch does not apply

Thanks,
Namhyung

> 
> TAKANO Mitsuhiro (3):
>   perf evsel: Handle a group leader without a descriptor
>   perf record: Avoid looping on a weak group that was reset
>   perf stat: Refuse a group mixing tool and kernel events
> 
>  tools/perf/Documentation/perf-stat.txt    |  12 ++
>  tools/perf/builtin-record.c               |  18 +-
>  tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
>  tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
>  tools/perf/util/evlist.c                  |  65 ++++++--
>  tools/perf/util/evsel.c                   | 110 ++++++++++--
>  tools/perf/util/evsel.h                   |   1 +
>  tools/perf/util/intel-tpebs.c             |  13 +-
>  8 files changed, 545 insertions(+), 31 deletions(-)
>  create mode 100755 tools/perf/tests/shell/stat+tool_group.sh
> 
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> -- 
> 2.53.0
> 
