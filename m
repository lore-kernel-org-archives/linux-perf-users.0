Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617837;
	b=IxTPuqfYeTJMs9AF5NNpJDeFJZsOyaTKoevK4oqZIQVPEAy1QT/s5Rv0Ln1qLJNyIXIe
	 lcI7+0y92MbdqCnwgD+vdYSGde/8HdcHd7L4+2e2J06BZIorersc+mdYL8Exw4vE4NXsh
	 pEv2PiNuLrY/hywjWhlVea3cBWVIlsNam+dKjvXllDrGTNUwSX4Nf3+IoMueT55PtNLE5
	 L8fZLQv0lL5IleZxy8nqtnL6KxvZBFNfkY4PtTGvoxlWdJgkuy2GhY7aG6MJZyo18Dciy
	 mRnL8luQYl3k9dniV+xx2FyoYIdUwOp39b6lBhXzk4XE3mJycTYl46aNhFbDiuFrhAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D+tUNuywsT+xnDW15nyFwelG+VxNC7vz+aQ0a4tGrXs=;
	b=fuHDTFe2ClqtrZ9XHPOudHSXORzlT1r/AqOaAd1eURnHCi2blZC/MgNcjGc2JGl8J7YK
	 NcCU3PFiIAAhRAmUa3DARINcRkNlZJE7is070nD/79pt8z32gHodQOSFcPGPZ+nbc/sb/
	 rIPl6Wex3VtGrHTyaaTntU3+/VUx82eAJy7/rFUMyT54z2qLQU3dO4nvzni4v7eqFXiWx
	 VECJ48rFF43RynjSQ9OraQEKumR4cKUI4c2Lrq1qJiqpDBw9N0qYWeuduv+vyoOuXkvKM
	 WiZSVgK5jyxcnkjWOwdLXfdqUsaXH/5BxDqDF9ykQTStrYhZ/+03QIasNtJNEFtYMZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnr+dt4B;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751C7606A32E
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 18:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751C7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnr+dt4B
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso1009380a91.3
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617837; x=1798222637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+tUNuywsT+xnDW15nyFwelG+VxNC7vz+aQ0a4tGrXs=;
        b=Qnr+dt4BNB/CD1qkQX6bCwe/mGQT7e/Nf+d5QepXbW8UySgmJZWaZyp3huU81Mug+J
         f83rfHMQTntC9hvn3F/4rjek4tn9C0wFsQ4zjc2wBlYRGMQYOCbkZloo3XwRH6fXnyOD
         pBPsOvJ6etpijDSQO7hvEW+/ng+IH9+8dddZMu7r7vMR9p/+P5/vSpjuP471cePHtW1Z
         wSfsM4zVpOaV9dFBddL/qEN+o8962Yp3cMzxbU7v3+d1P5fxIfDN2qJm6JqnAdA9YJ7n
         sfXKQDEf8Bq35FC7bS/5xVhAPDrAKQQ1skUCe6uZ74V6Cmym638FVm2pRHPaEpoByXkS
         X3UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617837; x=1798222637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+tUNuywsT+xnDW15nyFwelG+VxNC7vz+aQ0a4tGrXs=;
        b=HAMjpWydEaAb4OJSAEfanrC7F1giaaEDw1gxe/zyNLF8xkN6Fl+34QHpdopXKIsyVy
         5tUG788P7V06MnsIliDo6X/F3i+WluuRM6X4uLnEHr+HOKcTt7l17zmDYKQkL8kWD9q8
         L+vN/c0lLTvatkHZhwqIZ5x8xntK5MwoGkgvhhK4pIb+NrWb05TVQ7zKdyD9RFURC47J
         9FFaK6EFgsSSljHnluHzJ5Sm6a6EvyKM50oWEodBAQesHM/VrcIqUKeuiZCCFw7dMJ1s
         tSEJeHgVtoyFjEA3eCSs6svUVMRRXsChsizLQI+WPpoJEhYETIBWayZgIzUVC3pz2OJ0
         6B2Q==
X-Gm-Message-State: AB4q+uHqfvrCz4rIgU8Noa+pKLafd4eAUEGzPlcA2JGaJnGALwbafIr7
	PJPEBAcEGB43COLXiJRiHLcerGmDr0WvM5HOgwiH8OdbR9DodstfHPjLJSuLEw==
X-Gm-Gg: AZFdTZfUz1Ci+m3rGCdMGQCPE0Oan96uNAKckguq+50/gUBTWT4snrnWkwWG1J7plo5
	G2eAd0Exlpf5KiLSHLk4zZuJoKm0KzqyE4Y+X3UhMkU1ER78KYdyP8905v4GJqcHjqW5TyhPHSn
	X+dkaJ/hB0mNp15CCCSP+/1ZOFNEhxWUAP7QK3KtApWsHZ4EqRc20Nsnx98TbpwsfI8YgQ5bYH7
	bruaws1utgbesF6z/kB/xzLkGubGJsPsBXyFz7gskPrlKIWCR0M8qZ/hWeIdWWFM8OB8Jilf1ud
	yfNFvcZaLQwpRI6vzG2MsMHgu3bQALOd6zXbqmfiMjK+qH9O1xPseq2GlRiEu4bFCx9egy9Cnmf
	FlvGh0hqCCYxmf7AJakmmRRZ5Xn1ncvn/RtDS3IqtynS+Fr98PTABy2zjFQH127NrHk8ZFDQ7X1
	yzZn8HH0NzevwnVRrVo/jdxYKBb3R4bp6GMvvEp8yggP2g+CTMp1N1F+oGva96J0me3uS4F/cwz
	b3NBeJEZPG89q+VGibHPg/qAJjAqnhM+wJ283+8hsW/Y50yz7hmT+SLKZA7uXaRWd07pf5HgDbc
	Lj1V4Q8UeyU+atYfhrxEbkDoQBL0gYOOxvwIdwgoPz55a3WB7UCyY53GplMQEvw=
X-Received: by 2002:a17:90b:5284:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b9702562acmr5267000a91.32.1797617836718;
        Fri, 18 Dec 2026 10:17:16 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm2863714a91.0.2026.12.18.10.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:17:16 -0800 (PST)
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
Subject: [PATCH v31 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sat, 19 Dec 2026 03:17:09 +0900
Message-ID: <20261218181712.1685747-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217150919.51959-1-takano32@gmail.com>
References: <20261217150919.51959-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  54 ++++--
 tools/perf/util/evsel.c                   | 102 +++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 528 insertions(+), 29 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

