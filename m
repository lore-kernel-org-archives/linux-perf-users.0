Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685422;
	b=XsJLxPsSIio4C2ZWkKvSYEd1JNN7nKReM8f20mfXesa+ljVkmrGDHbZ8yJJKdLpEXKSs
	 RIHFSqXfwTA63XjQVVOv2my9XM7zO0rc8LALsY/a3XuaYq/38KwjTmvw4S+JqYSpY3Y9x
	 XY+US9Jj+OhgDZ35FRTtDtcLl8At4gAeADBpKAFpcO0mO5kBt5l8NnSB5z6aqjqvm691R
	 uQBA5S9QhLTUyQKpFaYirRiFl8uQcsalxluP5LCLP9ZIphh0OW5RDNqfPkn7rDm8ilTyj
	 tATTSMqbVjSMv05W96VyE5J8Bg08zEmRbJdkvQFtIkUEeHxoJ1ecHUv2V14en03brRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Mhy1ByKSwYZFBwKn5vIAJXrEODGpLlKL6V6ueCmH5o=;
	b=oi26+49yaKlkyRO5KulcizNGCfI+x7M/hTwbEZaBlhQNU2pFw9Gx5Cp5wm0QxiGCW779
	 zG/f/dco045jqPjkGKXN7EYnXa4LPfN93YyApPB3fqtxxXyiuFuzUteblXyDL89E2LPp7
	 BRvLPMLDqCvBfNMqPvdA/T3nrT7VZmqkS25A+PJ+iUWBrsDSlDrPGZeNL6bShjpfGCuhw
	 KjjBb6TEvIGq53cP0EyjZsCpj8cum7dNH/aLXFygJtTbhix9P02LAUGKfwXoQkzZh5k0O
	 WRZX3AuiuTdJcHBFCNX/m/ngwOvNX1IwGbYs7yO2icbFdtYHrolt8FwINyVkS3ZgFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp0HsSHO;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD1C606A32F
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 13:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD1C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp0HsSHO
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so1981706b3a.3
        for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 05:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797685421; x=1798290221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Mhy1ByKSwYZFBwKn5vIAJXrEODGpLlKL6V6ueCmH5o=;
        b=Jp0HsSHOJGadJniinCnG8UUzo3RYEtp2kj6e+4OxqIKJ1WUSywRCus0JEHmvb9sC5Y
         0Gx7vTxLON3TYGcJ0oSF71+xyEi5EqgNHDk4rSXe05L+0/sK6KTX8kMI6NJpzalcFYDq
         +BMqgx9V7LOt0GlXFkIhypSPVhejz2JXOMRzquiyS7NI448jawv1eHq21C5DdLh/0Ox3
         L8lbmAPU14374iwEstDyJf4UBBNVkrNgM5RexiNZXcVTOPXRJdDuLmCqINGYzU9CW8ho
         7PbDLP+obQhIxXSiQpolu5BAJ0OIYgATZXkHBpmqxsTOfy71zNkquqrBQE4ii2JwlN+t
         bgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797685421; x=1798290221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Mhy1ByKSwYZFBwKn5vIAJXrEODGpLlKL6V6ueCmH5o=;
        b=wabThxJcKN7oIshSftKJtAp87c3GUQZpmoXH7uORfQdIQPPorKGkCcvMIoTQXd50b+
         VEoodNeCDbA+ZvwWC5cXdPB1Q1UyTJvMmtfCW2yiBLSqB/wk8mk5oQGW0/o8zWuh/Fzm
         fJd7n88NjfGPkCOTlJaQ5oDWkA5hUPnb3IzUvVJHpye3uYMpyyVj0fQZaDeOZkCw5Fmp
         nGw6FFDoTe/kMt5piXx6RGn8SNKeteP+bpFzzP5Ef66OSMYCoxOU040S37mkyo+cjXRw
         vncdjtQATslwj7JCAURi4X13iqUtp6N66VQP3vN09KASbnaKdf9+nl1UDaHtuPNCeuLR
         z9zA==
X-Gm-Message-State: AB4q+uFkpCL0wSV8nQ/OIP6DnB3MmdwT6ysU1vEKLH53wC37gipa8LFc
	pmGYFlJ5c4VfTMsY4Fr9uCiHmSaKdarlNchWINU3Ch4L5JrPZs3FFoP9cbjed7uh
X-Gm-Gg: AZFdTZf4Aob2SZO1AkfbXbSjRew7lbz8ox/nRDyRzuw2cP8GCyaWnAcN17PLCh+I2R2
	e8oV2G6xzGdjSyCIoIimZOs24fgwLunLxsMcy5ontPHZsdPhM/xftkoludbgrUS/9uCJEuMWuKY
	Nohdyu12r5tePgT9jy5uUVpjG01NhOymR5HEx6nzP2Hpwq4SFgnyVsllviGPPJ324hMYKkEtCUi
	f5WVDYd//LSjlPnDJzs9Rav19i8fnL2ZgWVad0Drht7CHyc5HQmp+51GFanmeyJOSrke+L+a7bm
	kSWl2+J+tWf1NKSdOqYPVSb1i3X9WwhM5NYgryKcm9WruC3XXMAhuC+yMQ2pHJgdbTXEZ45r9wq
	sNG6ja8W4UWfQxi700otx6+bspoPTAzUxJxrAOMHoOSQfozzfzVf4CVEMT6kqJTljLDkOjcUhKk
	RwYA+JJt1dwRvOEaqatgjnW5L/VN6qv5d3Le1a2/JDGNb7G1TkMInsH+wZhX0P0xBYNtR2J7IoG
	O935dS7ZwIusJ3WAlf53rJ6HdesTwNm5zrV2i2+LsgucI3+dGlGphsr+pmbHjoYJDZBj3EJ8G7p
	ULcasKP9JdkahRXg0RXavrquoKekQrJnBcbwxqEfyw==
X-Received: by 2002:a05:6a00:3409:b0:8b5:9654:d331 with SMTP id d2e1a72fcca58-8f245c6424amr1317808b3a.0.1797685421068;
        Sat, 19 Dec 2026 05:03:41 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm1311290b3a.26.2026.12.19.05.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:03:40 -0800 (PST)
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
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v33 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sat, 19 Dec 2026 22:03:34 +0900
Message-ID: <20261219130337.3527051-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayY-vHSsbZ9rlx0R@google.com>
References: <ayY-vHSsbZ9rlx0R@google.com>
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

perf stat: Refuse a group mixing tool and kernel events

A tool event such as user_time or duration_time has no event in the
kernel: perf reads it itself.  hwmon reads a sysfs file and drm reads
/proc/<pid>/fdinfo, so none of them is opened with perf_event_open().
A strong group that mixes one of them with an event perf opens cannot
be counted, but perf stat printed the events and left part of the group
uncounted; it stays a refusal now.  A weak group (:W) that mixes them
is split so the events are counted separately.

This is a small series: the first patch lets get_group_fd() and the
enable/disable paths handle an event without a descriptor, the second
fixes a retry loop in perf record when a weak group leader was
unlinked, and the third adds the perf stat check, its documentation
and the shell test.

The text was written with the help of an LLM assistant (Hermes Agent);
I reviewed it and am responsible for it.

v27 addresses the Sashiko review of v26: the perf stat check runs
before evlist__create_maps() as well, so -C cannot drop an event before
the check sees it; the group-fd helper sets EINVAL only for a leader
that was supported; and perf record takes a skipped event out of its
group so leader->nr_members stays right in HEADER_GROUP_DESC.

v28 addresses the Sashiko review of v27 and a four-way review of the
first v28: the open error of a group leader is recorded in its evsel
and handed back on the group_fd == -2 path, so a weak split no longer
depends on ambient errno (the -1 of evsel__tpebs_open() is recorded as
EIO), and the shell test guards its cpu probe from set -e.

Related work: Hang Zhengyang's "perf stat: Count kernel events in a
group led by a tool" opens the members with group_fd = -1 under a tool
leader, while this series refuses or splits such a group before the
open loop; Ian Rogers' tool PMU changes touch the same code.

v29 addresses the Sashiko review of v28 and a four-way review of the
first v29: __evlist__enable() and __evlist__disable() no longer skip
entries without core.fd so the member walk runs for a leader without a
descriptor, an event without a descriptor is a no-op before the tool PMU
branch, the non-errno returns of evsel__tpebs_open() are normalised to
-EIO (and tpebs_send_record_cmd() reports an unexpected ack as -EIO),
and a failed group leader no longer marks the thread as bad in
out_close.

v30 addresses the Sashiko review of v29: a failed group leader clears
threads->err_thread in out_close instead of leaving a stale one behind,
and the perf record commit names the commit that introduced the
skippable removal path (Fixes: ee27476fa300).

v31 addresses the Sashiko review of v30 and a four-way review of the
first v31: evsel__open_cpu() sets errno to -err when it returns a
negative error, evlist__is_enabled() treats a supported retire-latency
event without a descriptor array as open, and perf-stat.txt notes that
the event parser already splits a group whose members resolve to
different PMUs.

v32 addresses the Sashiko review of v31 and a four-way review of the
first v32: evlist__is_enabled() also looks at the members of a leader
that failed to open, and evsel__open_cpu() clears a stale
threads->err_thread on entry.

v33 rebases the series onto perf-tools-next (05ea09167e4e): the tpebs
ack handling follows resp_fd and tpebs_mtx, and perf record now only
guards the retry loop because perf_evlist__remove() in this tree updates
a group's leader and nr_members itself.

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-record.c               |   2 +-
 tools/perf/builtin-stat.c                 | 193 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  49 ++++--
 tools/perf/util/evsel.c                   | 110 ++++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 512 insertions(+), 30 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: 05ea09167e4e455edafe3bb7d8e2d09e820675bb
-- 
2.53.0

