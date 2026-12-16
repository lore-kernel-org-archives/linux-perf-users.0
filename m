Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395343;
	b=yk0znl1ot1dT/MmTBFe6zBL4XyomI+WrkiGez5c+HNj1RMLPz+/ovIae3gddgEFjw73I
	 AUWRN1JXx5CPkHqYFkoO+GTeZBBqPKYCjrTOaTEIQjU8LA3V74QCA3yy0HV3626jEoopM
	 KeCpDh3kRgTfHdCD5aGE4GGGUxLTVmNcjyZdR+fppXvhC+/n/B2TslqRIet7EuAIoq00J
	 NCYGBA5nUdN+5GMgnvJEQBe+7uPd5LwXS0tp6B89C9mRy4rej93/rBAo1WOY+sIfFQ8qS
	 CJ8qHEuGUlr7GsREa8fIPYrymM66WSPGpPszzry/i4KwAZXmaUQGWKHxQ4LI42i3EVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jwOcKcI6Q3YfjuEZmqJbNmAwEDmE7yDEHlQV/1pwRm8=;
	b=nwW+zmyfnWAB8mjXO3QekNfLjtSeEVHd/ClwHI+NbFYhoAeHdX1RGok/HqggPVe/0+zQ
	 Cs0sj81++j8rwXA0Ujvfp+KdHQ8i4SdNKed1UAIeATlUi3fwJMRgsf5AUwy5APA3FCUoE
	 f4XwnTLtLFlJdgaI+T33iK10XPyK4yWMeLysedB0rAOTnrgGY6x3xfG631i9dSo13iCO9
	 q2L7wkLUhuNCocqmDMn6U0aOGu7rCmMLWYo3U23A7vsjrSZ9MU07DQhC5a1HWvo9S1RX0
	 1HXBU7pZxbRc6A9Or1Tw1BlFA6HrjGXkDld8C9ca4NXatgJfdCGYTqWQP2jDjJ3Fkhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZ5B3h3T;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0889C606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0889C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZ5B3h3T
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2494331eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395342; x=1798000142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwOcKcI6Q3YfjuEZmqJbNmAwEDmE7yDEHlQV/1pwRm8=;
        b=WZ5B3h3T+trTgE8d7mxWMinw68Q1d+nVsqdyHcQx12DxJyLn2cJi+195EWCwU9YZPT
         VwQaxPo7F66QvYqlllYKWOPcTjABF4Fjn8lo2tJ6qRqZxJDCsjXaPGWbeoYkZ7owcT+6
         aQEuq2u/agcWGSeVx5BI57/YjPlVE0A/dAGTxrHB8YglekuSSaN1f84+pdSuSxcNGfAs
         +663Thd/fLIRpn/bZdIPy/nf4SNNI2L+OASPvHXzmVHQ33koCXUd+3lt8jNhdXZ6RPAI
         gRuhHEIn4WQPBlHBvMSRjOv6dXUDOrZ9phJKzQohfUslDWBy7E2sCDA5+d/B0XuwL3xl
         hMJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395342; x=1798000142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwOcKcI6Q3YfjuEZmqJbNmAwEDmE7yDEHlQV/1pwRm8=;
        b=xhF/EQ91RA57KKHWNfjwgIylgEQc9PWzYPJNWij4BMFaQADwYdQsx2AXdY+QgrUIzm
         enfQWzrb5WHoB43DYg22JIXq325SpXCmnoXQ1tiRAtLl1BfudQPD+r65m6nCJnfDCX1K
         KwkMak5Z9J8mbkhmRHFexYRobn61t3B2B7a7BPirJm0EqJTd38mgXVA0Iw9qyMlzi9xH
         U5k5wCExn0OZVnGfu3/sX4Jhx1y/dAxG0U0c4Vh1WZMHaoZKB6PI7/wbO5a+l4seKjlX
         D/iRFTlIw7PnSJpTUt8aMX/bXeVOINntducfIlfCypynSS8L8zlevBuEvl9Sh9eDzmGG
         pVOg==
X-Gm-Message-State: AB4q+uGyCGwVX7HFkDxsgpS21QO5bTjbRR2pABE2Ed5RSRsuS35WiFFz
	keMLYVNEE5AJjapi/kvYZpx6ag6z+USQfLTM8j4Xa+n1kPFlef6oyezk0O/xLFykX2E=
X-Gm-Gg: AZFdTZfMwmZxNTG8rlRwxCAX8YzqUzPLTNSWAz5FhM20T7t2JtjHyKU/CXxdumrBkC+
	LB9sTjCDMQ3wlxua33W1C8ZSxpyfDZ6EQWm5b4a2k23XJx7aiL/ovjaEMUbGjZcjTKa77KMbRen
	ynRK+H29sVIdknrvPIt5oKiQy8Zz6DYNXitpuI3R7YfN635cn0fp7oILMPIbLjNI7B9XyWxsvbY
	lCxUcd4THO6t2M1jU8xYgdBhVG3Pwl6UG+3m8pacxElDHmNyz/TXTSIQqQ7t391UUQiBCcznFyF
	LzsI+BfkXfg4+N22XOBaMyrjCk68P/saIUQZ4mMynjERBa2Q19UQeaVH6nFkaECqDGm1syH0v7b
	GxA1lb0UTpvwMAREQF6uhorM1CVrwDx84bVzzPw/88g8Mn5mp99sJSOJQWUubANtkmmjLgPk0ea
	XYSF+jN1RuOHImPq1f/PlFf+1RIJglwaG9qEl65IWSeG0EkTM3hIUxuABn8HfNwTfFPlR0WqlnM
	AUttZurwPNxFMKQB1lyn/1kf/WUvIyRWdomxyummWLZKEOZS5wte7N9xwO6PnLmRem4jS6zfQ93
	VXjW51GgDaGqkDSNffG23SZS7XolPvVwn2ZJQ1DvgQ==
X-Received: by 2002:a05:7301:4b15:b0:387:717a:9086 with SMTP id 5a478bee46e88-38a5769a668mr1165896eec.21.1797395341908;
        Tue, 15 Dec 2026 20:29:01 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm8969952eec.29.2026.12.15.20.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:29:01 -0800 (PST)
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
Subject: [PATCH v26 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Wed, 16 Dec 2026 04:28:55 +0000
Message-ID: <20261216042858.1914294-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215202753.1520091-1-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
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

v26 addresses the Sashiko review of v25: the perf stat check runs
before the CPU map check, a weak group is split in a linear pass over
the evlist, a weak group holding an event that must stay in it is
refused, and the enable/disable paths treat an event without a
descriptor as a no-op so the member walk still runs.

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |   2 +-
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 tools/perf/util/evlist.c                  |  16 +-
 tools/perf/util/evsel.c                   |  51 +++++-
 6 files changed, 429 insertions(+), 7 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

