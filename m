Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414725;
	b=zwfEQdHIyC/DhJfWF9aMuaMswn6s0jshl3UlPvrFz7w3y7uTOvwFiHn2BFqZR71l7UeI
	 5FKPwsaNx1A9EXL4OsxTJ1CuASgISp4jL68vlvxh/4nCVBuRM/X8/os+jkOooD7Hud3++
	 EixoipDmcPen64ijXplOznSsv30KyqfXyV8YLlbb3Usgw/bn9ymE9i1b6Ngh2C5atA77B
	 Tn8MkT9Yix95bUBPJlio6r+sk0UxmuXDm6sDUoSDlHt+6a3zC/VXv6yUKKDPzb8H/JHJc
	 aZupsQ3nP4G6xqtMk55KAP7vZyjAKrNMJBYCuZJBgxzzWpqkxIEK65lMwgwgHifNV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JzAwdKTeOyMtMShxcHyTEptWdZDazTcdz25XRWeXZKY=;
	b=rf7sdeIE9vgHvTWb98LHxMjvMPYlJ/6BPBWmS3xO4jLE5nliLlTNn1JHO3E9maQYUZOU
	 BFTNwOyDRzCmBJOqm+o8cyCCkhD1jh7JTItQWDm2R9vvEoPDnglAA3ppSqkvGe715UoKP
	 OSg1/6skXaRIF1Fk7OpPb2rtU8zasPaeoQPzuZ+XDs/2V1HgvzQNPhdAWpVFL64L9cZ+j
	 RdwOV527BziDX5jnukLuWs8SZgyPgdkffvrQXugVbxoHJWNuG3ryIUg544qwGD1IuoNv9
	 ME4MRJQoILU3soo88hJqX+XJVQoVd9P6OwrASDbZxEudi1C0Gnuzo5okArDtZDsb/wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLOVgGRf;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CCC606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CCC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLOVgGRf
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so801841b3a.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414724; x=1798019524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzAwdKTeOyMtMShxcHyTEptWdZDazTcdz25XRWeXZKY=;
        b=oLOVgGRfHDZpFAu3j6tFz+Zj6Jqs5homeJDKAjzxNDvdSnOTDaa57UbB5FjeZ7lKf5
         ex2O2ZGM2zYbGpKL3aU0WUrnaLNRB10KAjA+8Bu9gDKY2LxqQYTkecc4UuN4EwxaL19b
         a7aRkh+aOpjXww+Qo8CyNkhrHNVIdGE6+nJhgNpZdHXj5VAzHGepQdWdhMPh7CPuF9ti
         ZTpYaysZn25SR5jkjUFfuc87h4zy86nxb+bxyWyAk4WaresDGABNm8wOyTKx9aHSDbP9
         kYT2nWYKvrsrCZQyIFFssjQ1l0PFAcYUMJ98/odxB5kbzTjMapdTJof+3RASl5+29HJ1
         GUMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414724; x=1798019524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzAwdKTeOyMtMShxcHyTEptWdZDazTcdz25XRWeXZKY=;
        b=V/8wFbmK2P6FjkMNgxUPf6+iPVk1CJUYyvnVQYPoND9W3zAXRiuGhBcd5pqp59YLzr
         g2gfUNiN8w8VZ5OLUZoUFbK+Aqvr29Hu+5xoYbS8oHCl2cMX5xSArG5bsm9ig1+mQ7t6
         hKs+SW9LxwW37PxvjYUw4Wu0k5Xnjk2xDQx2iQnv9GTAgQoY7pI56JUMLyG2OGnYPR+q
         a7qN0ynRLqrvuxWuRTXENFqFVU+r+XJ7TRXEu1DTDMEmUk13ZVJJ+8oCVbpl0qoR5PbZ
         wCU3Ub1VR3zKNu0Ovowt2/oVXkIC9rmkLYHmIB4onx95i/2fiW+AP/uQ1tYLZGHrf36i
         xJAQ==
X-Gm-Message-State: AB4q+uEd/pxEf7bbchZw3mWwdL9fABhjiZPe6irpQRt/hsuUpF3cAyiR
	jkRqL2yIzyvMQV6GovKjwCX8iSoupzGczUVj2JeIqigRJFCSiTOnW79PkZ7fZXu7fbQ=
X-Gm-Gg: AZFdTZe35YnYbrBqj6rwHbsZDzadt50gKOyBwhQd7utYIi43q33BMb4et4PUCMeyVHG
	SeXtJxrQGtlS3Ws5hfJkvp9/p3vbesFZdAMit9Z9UH3Unfoa/uSQIp00elMwIbbxbJUkzMa18Rm
	FsAJKD/krVfsbV5/EJRXG0f9Y4rvJ9hwQOjMAn2alu8OneiWGK697ilx/n5GlRQmWpfGwC0KyCm
	H6vxI4EaED2FUEnToWRVahClvAHC2vvWY1kKjsQ/1CjmFNkumJwmEvOmwhFjwrVZ95K5UtzyLfT
	Lfe8VB25RSGaAqWbolGDjxKiyZ33QpGBLCsaPy84FcVfjqKoRbr9bAI57IzIwqiYw5zagucIikT
	C9yNgrktcXh+fAtVC7Z5M1JjqdOgCviRacMXJk+BQPF9TnGyLOERvtgQb/YF/mCZrwEOrHMgGlu
	whFQBFLPJvfJuhfUD+VirQMMrRkYmUYnl0A07euZUQieBjiI8iu5ubNfTmqCdkKQdwOyxUVzNwG
	ohjmMeEE/hrfWbw/PyGPnEJO/QQgMT0EXSb7HjB+Z/9UuE306zyZI/2dpS4A414ZCXy5J6TOnmE
	FiFpXBNzHqJtHDC9chCvwdAhAPSUTq8Q/xPWeJcmsA==
X-Received: by 2002:a05:6a00:2e20:b0:8dc:c50d:6061 with SMTP id d2e1a72fcca58-8f0a323041amr1607591b3a.45.1797414724071;
        Wed, 16 Dec 2026 01:52:04 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm4783607b3a.23.2026.12.16.01.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:52:03 -0800 (PST)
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
Subject: [PATCH v27 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Wed, 16 Dec 2026 09:51:57 +0000
Message-ID: <20261216095200.2230078-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216042858.1914294-1-takano32@gmail.com>
References: <20261216042858.1914294-1-takano32@gmail.com>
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

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |  18 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  16 +-
 tools/perf/util/evsel.c                   |  56 ++++++-
 6 files changed, 450 insertions(+), 7 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

