Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143538;
	b=yD6YsiT2SBINQh8uGofBCTfTgZOChDSrxJoJ/geLzAESG6QE74rSiLAtnCpBqlcjNFjT
	 dGjqXJUT/aBDSG+1gBrElNHrA4Wxadh0VhkprHMwalDi4B74R0iKiI1oN5Hdm6aUwMTw2
	 X1PGCKZOa6Kg+xQSz2y1q8L+cZmr3ckClHjDTJxuXFK0HI4uKAPmqJRsDdSO/ehhjf2iw
	 emJK2WD/x5yqafmQiM8ZuGcpjegaAFoYzUCyuKGui+QFZaTd8T9hlchZm5iQdXQJmZhok
	 XJ43l+wgI8UIIOzO+BtKyblBoJTe10xBmQE471AI5fDvkb5RrY7FdW7xqYMNmcAFqiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
	b=Yje4rS4IhUmgcOsQcGlm0tDE3KXZFc73KzHZP6w79JmWfNkcEJjyzrEP3CfGUumVO5qG
	 RVvcGn28WE9tnbyHBx5SCkNyTTF2nOuneGIXXVsR2iQduRWF6QLasE0qTgP/9vB6lrai9
	 ZuCiFV/2Lp+A6cSwsX9psG+GmdB/D0n2zX5G84mdbSI0c/Hr5pBHSvzOARjZAjQqqg8pS
	 SyRDyNOvZ0yX1SZLfZgJqkvsz0NlTtsks6HW84XxZv801LKTErzIjfJNqg0QgtLTHyjF7
	 zU8aXEuJPqgVie9uFMkoB8Y1DlpDwRVdXuvIjjBvTwhRbYRzkMR4AtfD//N5HCML0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HBeTS/ej";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54D9606A321
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 20:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54D9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HBeTS/ej
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f154008758so351964f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 12:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143536; x=1798748336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
        b=HBeTS/ejRJtY6qMs30vCThTM7vcE0XHWUFhUkWBuoslw15ak9THSLKdPmSAuEWIeEy
         Qx00i/t1dGkTqX7ynbXz30D+1NLNctxiKMBuzysX205B+10rFRwN2eZQSxxf6Oi/5rIQ
         apFsr0Zf2AiB7XgLC7dCtYtaZ9ijgUbZfmN+Ng30fTjmn6oabbUl1Qa/gfTAQ6/hbSdj
         tCE8IjyWWNcv871oVzygDFEO8rAmFVw4zojn29whiRrqhSRQ8pfmr1UYFXKJGJbcRuHG
         l1Z4kV06+1LF14QWqGQcozjn0tYMwli54yLFvWHdB/G6CGf5mHIKxpvyp3vKS7o0g1y6
         EHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143536; x=1798748336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iNJ9b+sxLJ5E+/q8AVB+jECvN6WIxFc8WjmXt0cuG5M=;
        b=HX8iZ1suttJkgiBx9KeFHz/c761MJ8ufbeFGuWcAG3+2FQgSbm101njWVVpnyInP3z
         2T5Lwbvxah5ti923on3G8gwrPu7HhZLCbQNUsnKzul3WCFnOrPykUJo2mUFJrhwxJViS
         AP80WAA6UmKqa8MOw1xgoERGxLjkYYg8b+nqGsyMYLH5Q9MsxefIjjmLfoZb0byhYUeE
         AxbcdEBMe6nQYyvevgWI7Ij6WASqorG0iMrN6IyzqsqbyoY0X7+x00nmWqHgOKiIWQhQ
         ks/Sw92chzAH2Mzqb+mnK/jiQQj9BfxKC7+oTF8NKxHa+YzOlj/GkQdTVDe58gKh7gpC
         x2+A==
X-Forwarded-Encrypted: i=1; AL+hErEhvVGWgUhRplqukn9QgucWEmFJMlGx5rtNx3UiEXkb7fZh11CS0jNfJeSYDMZwjD01VBDG1LukiZ7s2oDaXHgH@vger.kernel.org
X-Gm-Message-State: AB4q+uG0lxmIfnjx+2OVsdxi42TaTxkf5IzDkPekOinFHuH+YYt35l4g
	IUWkzH9y5brqBjthCHfIvR+9lQ0Jho7a505hCL5UVsFfCeYvB8J9laA=
X-Gm-Gg: AZFdTZeY/endL1NjtvxJMcBWivxyB3By8BGc8KjKzNIWeFZpotSr1Z6GK/a/0UmZ2Hd
	0p96keqZzTrNd+YEbQHA/JUcXzrMz+e+8QCYuYsIQ0k2ZG47sK/l79OsNiY4+tuJF3aS1XRWu4V
	qP/TzwOEk4K9mQuy8Eaak22GChnzRVDSBnYKfMFJmdjuaN8PlHBE/+fHskBwlu29ZZTSYtydWQv
	MlYQa4hy8AGcKcOdI2A0FOes9G+vLY5OWFhfRvqzb2vqivC5Ska6HCoTrM5hDPu6/njt1M5g6Wc
	GA9IJHkeI/nw8Z5f0Qp5RvrQ3Fr1lZQh5lR2PaMd12Xf5Pf4lrlB6i/2nNhvV0r6P56RKo0qP3e
	xcf0Jq0Qmd+a9OV4VRm8WPzImuTH3gXSGSGo9sH9RIwYzrDdvMbHD5BIADMuw5uMY0kh/FfVicy
	XtJ6bO165G33kg+DbtIinFEVl7uNWbZ2Qp6eZl1yLuidQPGzZEWLEkUlv/I0VQhjC+ToOaxGHUY
	nw2bUd0Z2VNWlWSb3yFYOEZvzN+gWvgqh9UfvNUPKY4DMRBpX80BURKUspx+YST1N608zq53a28
	KShJQ3+h7f7l9V+WG8S4UAgC9QaB6zpIChaM
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr16431821f8f.39.1798143535866;
        Thu, 24 Dec 2026 12:18:55 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm37489017f8f.30.2026.12.24.12.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:18:55 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 0/2] perf: Fix use-after-free of ctx->task
Date: Thu, 24 Dec 2026 20:18:44 +0000
Message-ID: <20261224201846.3749435-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

perf_install_in_context() and perf_event_addr_filters_apply() both
read ctx->task without holding a reference.  The clone-context-swap
race fixed by commit 6f85bca6e8f03 for event_function_call() affects
these two sites as well.

Patch 1 fixes perf_install_in_context().
Patch 2 fixes perf_event_addr_filters_apply(), including a guard for
CPU-wide events where ctx->task is NULL.

Changes since v1:
  - Patch 1: Added note about pin_count being a performance
    optimization, not a lifetime guarantee
  - Patch 2: Added NULL task guard for CPU-wide events where
    ctx->task == NULL (not TASK_TOMBSTONE).  Without this, the
    unconditional get_task_struct() would oops on CPU-wide events.

Tristan Madani (2):
  perf: Fix use-after-free of ctx->task in perf_install_in_context()
  perf: Fix use-after-free of ctx->task in
    perf_event_addr_filters_apply()

 kernel/events/core.c | 53 +++++++++++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 11 deletions(-)

-- 
2.47.3
