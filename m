Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451114;
	b=clAWUUR/4+95SxOwBL4KCM2OvQapHRERNyLDQNe7loVAA4gWt7Bbo/DJpbwia3aUtzqf
	 lGf5ln5A8ceHbvswx5dRZgb/R8Tb4uF/gSWMxCGNh38VzRIYlvhr1tkplKHeVBFW53GxT
	 NHbmBwdAt8kfoDf8kui+bMSZoHk4tjDHW+F5rlxw4U3D/DCYgpUKmBV1HbqoLDW/O8B8G
	 O0+eLYHO9Rudn4i5TBhRT+4h/1W6QE0RpWJosyvwVCsMNPw/HckeCLcd8WAPATADc+zc7
	 bkmZtny8MlgaAXp9iR4XFNfbEZm5CDaLCnqG133w46CXNyRRCYmWpXnO029WM4MkG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qXyMam2m0+2WKPdjthXZoF8NxdAZEECW8YdrfItxJz4=;
	b=T13kDJTPCfyzeYoNvjxF2udKirTNC33r3caHqy99xKBVL1gLoxyCY5IkoB7HvUGzCrAM
	 9EAvTHwaU7/4/AA9RzAT9u214l2e1rLeXv4K8fCXyP2z8e3ZbokO4rMBaXM29L9FRo7Tc
	 ln0Z55BSw0ya0C7MPr+Up9nQq2TpGevh6KmOKYaFsbeHyUXBXLtev/yOL7Rj/LtW4LLj6
	 fLFdXFDl43wC8iLPSALygRst8yqHIsBJHMcMiCR7SUHSMKDvSMo/ZlocZOSKqxxqVcoMk
	 /wIoXQFrdDbi7/zIG9TNGqhRxbIZrCuz5pb2Om590JJNLmbsb/6FI6ymwaMBGDYP7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vISi3nKf;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CF9606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CF9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vISi3nKf
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1535529a91.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 11:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451113; x=1798055913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXyMam2m0+2WKPdjthXZoF8NxdAZEECW8YdrfItxJz4=;
        b=vISi3nKfPUM5v1jhSsC1AmBcrTKTg9f9c+8DPl0Qz1HauZ/oouag2CK1o6T0uAD2iR
         EWv8J7ux7DGW5jPQi5Qf/9YObYx548fdJbdLMJroAr03vy1bq6gSER3j0cGFay9Eul2K
         klkxLrJNyGodkvI2gFsBVR4YwAfYlEYa61IgqWhmNgcjErRwEAbvsLIfpqzJdTxjovav
         06eIq5W61dzsJ5grEavSZXa2Vs0K6etnBjZ7KN3Jc3lcX3QT2jeGRFbLuYu5+3icYxiS
         tTZIhTWhPgApqlhjxiqmpszcO6q8fANjJJn0qFMsm4s2S16KfS+diSccCmssII/DIhZG
         6ckg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451113; x=1798055913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXyMam2m0+2WKPdjthXZoF8NxdAZEECW8YdrfItxJz4=;
        b=WPzp67zxZKJX8nR6TDHhNe4f9cpFZV8yOFdaECoAX1x+aQAGqpYWogQ76ZT1p6ktfK
         io0r0+iJzkufFfvJ7h1NnlyT5kTW9jpm/MD+Cecj0f2/CipDaUScLhMjfSGytBic4YNs
         pKxVkxGL0eMwKyKW9VZ1n8+r5nFCKc6OhnXC/3z4K9PPmyoGEsYx/EGTH0V4vfh/hSBo
         2ZZEdGeLR/6Eg6iKdkZhYy36xtIwjA7QPwJWNqumjmrr8P88qLfzdgRvjdDXUjWdRN7E
         ivPGfqeG7tzhAEDAN8LeGv4q/abzJkew7org4zJTrGJg3jnEpabSu0783ZI9FnIiFVHB
         9JIA==
X-Gm-Message-State: AB4q+uELDFLChZkCbu1ywoHR0K7GblmDWJNhrNzfdbdV7Mg5749Zg8Am
	BngPf7IT5jsubIbVSkS4D2zhWF4FwcR4iQT7w59Y53IX7yiSdcrvX5j0wjQf0r2fKhM=
X-Gm-Gg: AZFdTZdZ4Sb7A5eY4BPn8hc0YUWtK60nx3PORe388HAfkY90UQjT29Hi1l7QXFEiJko
	6otLeM5s8dUZd97gPuBIrhFlA6rrWNQM3pUrDIai+7NNE/r818jNyU0EXnxg7hUbEvDUCMPJBzl
	XO6pD2H4SeNiLGUArQ73opzvrh5BZvF946JxUy8Sdc1SVYfBA9TzQKsW9iCn9tPNzBW93sQayhA
	PkcOWEo5FnnWysWZAdZxbbHS39cYYQhT57f7VTohHtB3feg42VNyTP2mlU7cy/ThYe1F3b1yo4z
	oxvvAGEBF6b2vbPaczpANPS5nd1Qn8SAAqIzamjdff9yuZIc9ybubXH4+K7jgMatSeTBsL60Oa6
	76lYDbZ3mb49ZNc766foJd9cAkTHiHqKu579NzGCp158ko7CQngcQLFt0sYDpLDYE7lGx1T2/nx
	KmM84IwfDh4tldsVvlTqGWYJaoq67RVCxAZIEmt9LNCVxHwyQ/k8upuBmRxNWNykyCzv8K9rs2Y
	2jgwuxZpJ5lokwAJIFtYyGo4+VtgmSAFCbW9RJIoN8sXynZ8wWsoLxCY5F1W7Z0aN2qHKDK+V0m
	A5E2uqZbCUR/You5VtQn1zUzsoFuGEn1KaWjx+wufw==
X-Received: by 2002:a17:90b:5249:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b94c904d22mr2913378a91.10.1797451113290;
        Wed, 16 Dec 2026 11:58:33 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm5212664a91.1.2026.12.16.11.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:58:32 -0800 (PST)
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
Subject: [PATCH v28 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Wed, 16 Dec 2026 19:58:26 +0000
Message-ID: <20261216195829.2632064-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095200.2230078-1-takano32@gmail.com>
References: <20261216095200.2230078-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  16 +-
 tools/perf/util/evsel.c                   |  73 +++++++-
 tools/perf/util/evsel.h                   |   1 +
 7 files changed, 466 insertions(+), 9 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

