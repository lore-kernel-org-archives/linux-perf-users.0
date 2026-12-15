Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366479;
	b=3GyOPCJZd4LnMomQVEqpWekz8okyF0V5QYfFNC9qmMPVebfJgBSZ8kW4E6wqspDpXD/o
	 /Memf2BMlSeT6dHrQE5Pwwf8tfu0DcrhjjSXQiwPoANXtBX3iq2bE5bawN3zTF4mZ4RXl
	 NVm37bVTsTp7i38EDoDAnPDCoKHteNr0F3FHtkaiso5c+889aWlflL0fThJHpurxRYcMA
	 BV2pC8x4KurnubMONFKh71VUd4iI4qHOGnmGd/mDzl9gWslJ9+tv3P0xX3+yjEWUZWZsw
	 QPWm20VUQuckxv0oUBh7RbsAxppApsSx9rMDiBhplN3PtmTFu8/kU4MnH2yMOi9Iy+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DzMA3x1Ejh73WbRXPzHf09qOgq4u8aaUriHms2XZYbo=;
	b=v4tOi4bI3pDjGajZtQUR/G5vl6z5RPvGSvuTx/fqFs4Kpt7JHydXcf/19LX6nMrvNpNl
	 68vT3dJ9tsYSRD1casWHrhk0jjJS0Z8lGyWzrwWsyyc7Y9WrA3ogQt11bfYyFkiP94sOw
	 wAvQlQrBaEaR57yNw6+ijSg7a+ka/5ISB/czioRyX4dWJwRrj49BkeU5BDND8ZGz2+LTs
	 ah6muLRu3C3wHlqF5apzYe2lyS0k7IZL7KbjCQ5bgyGvM84WfOYwZjMpMx6/zJUzDyqW8
	 x1FcQsxVjEkItoXNHk2J7Ndwft0GzJ9knwT27OrzMXpgADcviLgophnIJ4our7fuCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfRVh6uX;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67339606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67339606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfRVh6uX
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso1704514eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 12:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366477; x=1797971277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzMA3x1Ejh73WbRXPzHf09qOgq4u8aaUriHms2XZYbo=;
        b=hfRVh6uXbVP/dJG5d3umlst68FXdlvsFCcUBqoOusbD+uRGrabtTQuyTTJDC8/MQ4A
         TSsG2KcKmVL26hOkF6RUfpeEIEQa0Fjv6MXG/0+hhllERJb0Zwtvf9sB9EFacSVJNO4m
         f7uaBCttYCLi/MrB6/KM5c9by8nK97zVDgzHrLTQxsp+tNgK0FWiPg6T9p76EZjSqa8b
         U5jXgjM9A4nQ/JvVxSJeCHNFojufR0EPjs9HgOJ9E4JQkA1ENW4V/pUekR7GWg4lJvnL
         b+XqB/bcj2F8jKC23FYoDKZaKCUFj+GUBD+FTK+3vnn8uZ4hNiiCDdLj6IAClDjeK7qY
         q5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366477; x=1797971277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DzMA3x1Ejh73WbRXPzHf09qOgq4u8aaUriHms2XZYbo=;
        b=A8Hmcku5eKdtMT3WW24/byK27HmrF138qHNYCYHDNvBqpXkJCAv14iMdtWgcrbygBh
         N72SYLi1VOe9ulmBt/jxKfXcHxtAzIvhdKO+cIVaLZ6rSXq4S8BruhpbMkejU1kJMDRv
         oExzri3Rns/0VZm9IEEwemis6qs4nkv/EMEWsFX52J+diiybkGpkgKrNPw7RHiu8HVcY
         baI+mGUPs3JC4Qo+TUoAb0lXY41PaKJlwP9PJu6s0YKLkNMxMOwugIBikZcdKjwnTIQz
         WwI6HhJRgeCYqy/hEnWYFe42piDpbhg9fPhvAlf+RvZle6yQNBPNrgl815/9bsWqURag
         lfxg==
X-Gm-Message-State: AB4q+uHF6HCxe+tZIfor6P41G0RHds9E3kt7dk1kAGHG1/LTUrCR/EQH
	HSvC8Lt1y5xVaeV+8YJy0psobQF47v6sSC/939AqF4NsxEdvS7il7pg775biDDtpxU4=
X-Gm-Gg: AZFdTZcaDBR9rz+hhhjdhEQnFyePg8cDYMzaox4nFxEB6tr/+jrJmZY7mONgh8yWzpH
	bCjGeXnzZWz0SvjOtgiXkJUJzwzeeWbbRQbc6lZSnMWNz+S4sQ2L2gPvkYVTCoKXwzo1n/IN27V
	yWWbU+2DunXrwCLmotf6WVzT6b4pOctc6ZNLtN/0xlT1YaUxkyUPi9hzeQoIQTLl/5Dc7gTByhL
	n1ajfTySmIxepPfwEC4IR9vARRoWrEgxpfXEwlrQtTj7+Mr0zT/paKNfXH39gkSxi2RHEeonuOV
	lES3C29LDVIUc2G7QF/GEENVrKHd8eTK2Bh/svRO1VNBqjY1oLXLrXau7iUKDhKhjlVWtAIByiJ
	oEIHhKp0sUdUoGa+xYXzo6zJNpnxrpH62ocH2L3Lvgzevcpya2E93LY3IV4elm1+A6jwZnU0Cv5
	4aidE6fbtYWDChI6Gua6qhfe1pf8j6Bh+dzouht37po1fXpzGMJPPnMGnF80nZp5zvQK+yEDJ2v
	pDOTgD7SU1gsnlYnPSgEL9QqRhomzZ0LrTMTWPI0sF6nIll112Rukcgw4XwHIgnrkIdfFOm91FC
	qYLhGT4Omrcx6DLSCG1IjrEiFQqPh4DX/xj9Vhuc9ULAVLXOe/uRpalrLksPPo4=
X-Received: by 2002:a05:7300:6d2b:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a544144ebmr588397eec.22.1797366477368;
        Tue, 15 Dec 2026 12:27:57 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm6582951eec.11.2026.12.15.12.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:27:56 -0800 (PST)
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
Subject: [PATCH v25 0/3] perf stat: Refuse a group mixing tool and kernel events
Date: Tue, 15 Dec 2026 20:27:50 +0000
Message-ID: <20261215202753.1520091-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160512.1227308-1-takano32@gmail.com>
References: <20261215160512.1227308-1-takano32@gmail.com>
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

v25 is a rewrite after the review of v24 by Namhyung Kim: the
independent fixes are split into their own patches, a weak group that
mixes tool and kernel events is split before the open loop in either
order, and the documentation, commit messages and shell test are
trimmed.

TAKANO Mitsuhiro (3):
  perf evsel: Handle a group leader without a descriptor
  perf record: Avoid looping on a weak group that was reset
  perf stat: Refuse a group mixing tool and kernel events

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-record.c               |   2 +-
 tools/perf/builtin-stat.c                 | 159 +++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++++++
 tools/perf/util/evlist.c                  |  16 ++-
 tools/perf/util/evsel.c                   |  53 ++++++-
 6 files changed, 395 insertions(+), 7 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

