Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647268;
	b=SU+O+th3Ki9+FVAT4Q7bgJEk7v1Lcu/2GfVHZLsPiTqMQMeYNDn6c0NJjxyVvc9hxNNi
	 3+ONmXH9w343uxROCoiE97NoD1ua2VkUknrdShyDMEfSn0HtA6kRvN0L9JxNfAHlMuR8q
	 HUmhFuOShB5jQdCkZMSm6npCHfGNGPv77NtAYdM/+FrXCU2nF2TrABT5KC3ZIfAtj6DBj
	 g94WMl7rbmPw59D1I9MwXOTYnGihjU8gvpPTTvh4toT6JvzY1700pNHZ2lzivMhl2X86B
	 7T4Ct5oqImx0lACnKymeMQsYrdfVXpfx2cMSsBWLpyqX0e3vEREKt2rV1B7sPK+f6MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cm8M+LvsNd6Fd90J4SHFdh0YeaAue27NISfh5KA06uo=;
	b=y92HcFzZZC/OW0WofMYTIG5el02nnpDSLJpg5CyoZqZG02YiZTmQ/a9P+hrGYt6WzePr
	 MsceVkFrPOKdmgOnrrUZs/ZRH3r/cPjzg7xc1/D64Gfk8izop/lYD3hyaUKNxBIqAJE1B
	 IlWk/mrVA1c45IzBM8zCbBzIZPcOA7ZdOFHzaun5W63xD8i2NKkByD9Qow4lft3bWHQ2+
	 e8dxTwE/GY2YNApmuMMZWUz+DoZA/j+6x2h2yyR7DQG8wq6jgQDk+Llg8Sx4TMaBWNciN
	 1h2binf6GAvuT9FbsqJCjlEmUHrC6lv77vopA0Vtu9QssrDkgwabg7jTKabuX8v2w7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iZV8u/aC";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEF3606A32E
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 02:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEF3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZV8u/aC
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f557f9bbceso15121615ad.2
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 18:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647267; x=1798252067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cm8M+LvsNd6Fd90J4SHFdh0YeaAue27NISfh5KA06uo=;
        b=iZV8u/aCfn4D25S7KAuia6Xu+gP5QfQGnPCQ9Z34JR7XsVZNmV5h/ouNRyBSeog/5b
         //22fna2fNLlqjkZzyrt5Tk40tcToJsghlaU7RJzB2KkiBhDE4k4d0lDKUkBmsuzchpX
         zIjMXmY0R9QiTFL23RT6VxuiFnjLxyd0xlnxKPnfjc7XtFS608bb0kOr8JOJ9SyiBIwL
         kGQiWxiF5rSOte/eeWncojyuE3tChin0iWBgnWevqAJju4Q7kNtcKtLwrLwIcHI+BaqS
         UV8rpamMrVbBa5+LjHvd2bjd0Efu9EBbuVKAQCEs5FQpzbifukIiBRd1/YnOQ4YPbczJ
         /22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647267; x=1798252067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cm8M+LvsNd6Fd90J4SHFdh0YeaAue27NISfh5KA06uo=;
        b=hNguUJby1qln6HxYfhB4ym3yKqSKpYixanrTisB4OwINGHul87aK9K7FVzCA8LHdq3
         Pc6nuTAXVfORhqizWrEBM2k7Ipk/s5/paIIPFDBnZo01wkrAeWHtAQwJyCosX8TRfgmj
         ExSIbMJir+0QT4/p9PEpcwmhP5eZO996fpfDVV8WYycEiDm/lG71dHoL9nZyMUhsjPp7
         5Jg0CokrcOQjS0radhj9/+vzeWBTNfiDARQzcyd3jA+c6YRSBKHzCPlwe56Y9uW8gJv7
         0x2TyzYHXoUPZsjDSuAjKd4dz246lfzEZyFgLVTVqWIkzL2incaHLsLVQdjomVaVgJmf
         7tTg==
X-Gm-Message-State: AB4q+uEH+fNER4kNxnh9kO9W4M7rsnDh+Z6BCb53bZHEaqz9D2aAtTAm
	dT/+WXyd2KE9m+nEwFiXqdAh0SD04K7OsbRHt5DXaZuo7Ix4lDYbJ867Tte5lQxC
X-Gm-Gg: AZFdTZdrrxCYS9jEL/aKamGPxmVaYqahjxiWJ75Vv9yVe8pcthxvAQgMBJ2i70r0JgW
	VRs8MJ/5sj7g5jtqefWgPupvaNNFR75qX4ruEwUCT9apkptBZPpn0aKw7dHsV79nMuRGftRw3+4
	+BgJhrFTSxBavrV1TYcApdFeIuZQO2dY2sdjDZjU0gI0wW9pMI5BU9nuOdv5bps7p115a1VYMyr
	xCWMQevzZwWvo4BVlW7Zghnl+wo06iwSNdhtNU/gRwhLyoTmuYmzcBgCblbM1GRP/BiiswHRzh4
	muo0bfUMIHn+VY++5jnSkFfD0BIIBGGvxZojU9gsHf8u3uLf7JkujMJFVh4X2Y+gXJJ9R00ovSs
	Sniz5l/HFhDNlpsTraj61bth4h2oZvySx4j0DmPshpb8pTrYyfwX6pZbvEq+cVMKMvXP2wujMzr
	T87LU9D4fQ+5IeHSR5pyZjWOn/xpNJE6pYUfkn/om0yoxbI3gEYvuPBT7kQAYCy6tUy49q1CI8k
	34BSj94rCJ2/b6GzHqK/mGI/bswE073xZYIPM+pMxu52kEoBAqEBfdaAFE+sykqKhcQZg4CLo2F
	NC8lpxzG6lSFy59aBwH/YLYelmN0CWr/C5R0Ppvfgwn0EUP6vQ3EbjeAHQD/VlQ=
X-Received: by 2002:a17:902:cf0d:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f590ee50femr1826705ad.52.1797647267067;
        Fri, 18 Dec 2026 18:27:47 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff5d3sm2138395ad.28.2026.12.18.18.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:27:45 -0800 (PST)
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
Subject: [PATCH v32 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sat, 19 Dec 2026 11:27:39 +0900
Message-ID: <20261219022742.2399117-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218181712.1685747-1-takano32@gmail.com>
References: <20261218181712.1685747-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  65 ++++++--
 tools/perf/util/evsel.c                   | 110 ++++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 545 insertions(+), 31 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

