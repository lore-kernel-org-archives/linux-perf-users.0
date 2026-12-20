Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734199;
	b=kdmnJK0tHjIwOOn6t+hX4F82sZYZTNIYmjvFV7CNu+Hrgy4hvzC8oT+q9FZ+TM6TztXP
	 FYdk3IemgdURVHrgCcHiuC/nPlAdrtUrO3l+ygU15npm2iJyt1T6cZdvLM++BMthiRfPc
	 uRQkPkga5woQ0EMiUp8Lh4+hUI0K9VTZsLGvNaFA/dacSQ96Sfl2FQZFpG1WzAaw4tgE0
	 5YlevyiXjnvZJwJUG6fMRUCYjzGzMMnPXwSawRnPSDY63/ETjOp53k7vPBw+kDNXlnHde
	 6WH+gV8u5EWmS6NuD8kzmWxltqxovJDWNL6ReeEPnUHmvotbKymNcGi8A9vdiMfLFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+GPvXSrBU2gF+PEmzAmhmN19AYWXfRcLNcA3Lhl/z3A=;
	b=ebmdbbntslDwqHWFl7TdY11sa9LZSLKmLNhO0pHb5wiGszykGhP7JjtP63yR7WZ90xxn
	 LAXe8ok19cErdqNE2clbcgS8k+kogF3/8oUy3ouILoN0NmBRgC9mlwTFMWEm7vvklNIeR
	 GLydejXdM2pO9N3HjroPBmXnB9DH2AW6iEPpr/yVVkqnDY78BlmWZC8ZcHt12hUb/szt2
	 cCXFSgbbw1Yf7VFLaOahfIgvmV1y/M7naTaq8PqzZJGWvAFKalAnkmDpQfvYcxFZ4xYkT
	 EZ/11N/B8xJMeJaKLIaWN555WoYugIeyPbesN4VX1HZnUzYcu5LN6AJiQcLGiK2aKPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D89DE+Jo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52E9606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 02:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D89DE+Jo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso764251eec.1
        for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 18:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797734198; x=1798338998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GPvXSrBU2gF+PEmzAmhmN19AYWXfRcLNcA3Lhl/z3A=;
        b=D89DE+JoDvJwISUq5nvfAN7K2bHxcVejk3Znfp5MDgTnsFcllDQ3c1fpd5vUTQG5lO
         EN+Ffqp6xf1CUYSHEqE5abCn0uGZwAtAd0XCIoxnttkKMBoNFQkIHzLMIiA53HpakeHm
         vbCcb3Ibb5vySVr9dqGXQ3+WdVyfzjmW5uqaF3D0fElUOZ4hnThZAZUzjtAIxAAb82KP
         W1atseKOwI28BLjI/r9Aq8J015lBmTPJ0Gm9Z5RviYH+i1i4EX+vb5T4r4usDknLhvwz
         RPjQ0Q1rhmSjocw92b+N0A/r2GhP2v3co0E1aG6/fR2DRMC2GC32UzCB10C7G5l/Zg+W
         OdLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797734198; x=1798338998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GPvXSrBU2gF+PEmzAmhmN19AYWXfRcLNcA3Lhl/z3A=;
        b=qbfEpL7Bwy9e+0PJljG8UyHvGnfoa7vQbCLBhLsFoGpxrg+bZvAC1LvmE/Emcmhr/E
         HEu5W/aduEGNMZv04mQuRGtMJ3gZwUt83OV5snHrvekv5IkzcsxNLp8U9JIIK67e/U0Y
         UN3LAGh0RTUc2S8foErXx2KZaspYUfbaYa+jyPMXzpuX5Lrw88ZTnRX9FCVlnLiC40Bc
         JSO7TPPTlQ/Z1Zk/Uzcb2qObcO128nQHA4Kil3nlbrNhsBz1bxXQUYu6bwyd7soVGovM
         o9KWBf0XGyjjmYJIKHs/ywwls+PVK3kUQ2roRtqHb8ni6H4AHi3wnH54eGPV142T+woN
         jLYA==
X-Gm-Message-State: AB4q+uHPL4ogqU/TlZSsAi+GD7uursqRjhd4swaUe+rnidFrZSDqnlZJ
	121TYgF2dlzmp7EfKFZ7dmQe7bc1kpK6Irggedyz3ouwnoXKA53c6hG50pdIDK+V
X-Gm-Gg: AZFdTZd6JRYRn7woystpwDxN0Bdh1/pDp9Ud+UkumfLXHGFyEVh7MDFGrKpT2/fxNts
	kXaxzhtHsq92o5yQpGFHf9mDiglmkQltq7W9W7wJ6Kq56rFZSj/9KYwM4RHOx16exDAE61p83LB
	4UwoAS0RYQ+OVOByF/0X33kfN/mgvuoe+GgUhF1MuvAYCubYgjWblj1aRz5v6fMWot43Vz+hzYY
	ai79jIt1DWvryLEUS5l+ND/U/CfTr4ZrFgnye/uwOhM9KmLoElYZIjT3pw0/1gD/EIhnJ4CCEVx
	CjezES7lGkpj3IR9hbamgzmHEbT9GiQ7jYQtDSkMVThgbqM7Psxt1rIhgD0/akU0AnvxDkajU5W
	bsYPsEi3kkJ6irTiDKKfywgYRvzIYZKSEc5Ew4DXeBmhTj/VFS8YOz8n6igZuynk+qnl9oU5nDC
	/AgEOZkgmXdO0CW3wHfBn9BcMvk7+GvEysqi7UdOaG4a3txwyM39S6a7oX4vr/wH5l89vEPFrlw
	oulrrlZhUkQPrXEMfhrsbdui8Ry+2GC0lyfLbJr3Q8h2W08y1kajnKX9mFvP3fhv325MsKF0zUm
	6BNbq8pZ6hhG3Jnxsk6JQMLllNJOS6kkiARa5GaCiQ==
X-Received: by 2002:a05:7300:ad24:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a9a38e6ecmr5382577eec.9.1797734197463;
        Sat, 19 Dec 2026 18:36:37 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm10927927eec.18.2026.12.19.18.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:36:36 -0800 (PST)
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
Subject: [PATCH v34 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sun, 20 Dec 2026 11:36:30 +0900
Message-ID: <20261220023633.4103163-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219130337.3527051-1-takano32@gmail.com>
References: <20261219130337.3527051-1-takano32@gmail.com>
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

v34 addresses the Sashiko review of v33: evsel__fallback() leaves a group
member alone when its leader is not supported, so propagating the
leader's error through errno no longer rewrites the member's name or
PMU only for it to fail at get_group_fd() again.

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-record.c               |   2 +-
 tools/perf/builtin-stat.c                 | 193 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  49 ++++--
 tools/perf/util/evsel.c                   | 119 +++++++++++--
 tools/perf/util/evsel.h                   |   1 +
 tools/perf/util/intel-tpebs.c             |  13 +-
 8 files changed, 521 insertions(+), 30 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: 05ea09167e4e455edafe3bb7d8e2d09e820675bb
-- 
2.53.0

