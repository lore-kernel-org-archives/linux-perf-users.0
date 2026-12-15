Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361777;
	b=3pG1bZOr2rGelf6THKCoixK7jbcghkVIFkVD0enng8QL1xu/QRIbPAWtwW+g/vnjbBat
	 9/rYS5kX1P6XY9QQpm1v/Iay+DNHDGy1dDmHNp8aQXeBqOVc0mJuZ6T4w5jYHkuSVGdn9
	 rtNvSZ88IRVD7qlega9LqHeywOPHR6WiUGkvyqAOQ97MdjL9jsPnzZt5teTuQrWVNO4il
	 cjnn5HByLuIgzLsf6N/gftgueIIysy6I8NUcAYfhJiLjsJc/R/JUZwh9DwQHi8j4bsrT4
	 xPL25CqY4yS3FXyUn9MSdVr1aCCY4JhMIWPoeHPz3BqZx0QKRIG8Qh/exFXkoaUb8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361777;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=RyvkX6ScDCKf/etLoVi9G0ltfYY3TkvmqPf0wLc16bk=;
	b=WxKRgA7we8mQc92jDLf2PGAJMHvzr6dWuhxojooAczcerZGj/ZozrWFo/XbWi0fBjmjx
	 9z6hGlH7IfZQhs3ltxtSVkXcHLW8i56VOFaBW+/YyZ2mTtlT40/Urml41YdQKbnPTHKfW
	 7iuo0jnSwNuadyej64/AlrV57ubRNZ21Op28JKNL0fTOgaHr68TUK+uUeYBp5iozqGa3+
	 3GteaywWPp3P98wiQmbTYfa58zDwLuLvfxKExnDAH/S1lxSMPQhX3R9raXYpHaf6mYWZs
	 qozmOmKQDE92Nr8Y0vmhZs7VqLKtkyOLKFfU06hapfGQBTCYHIDEJXCjnVz9dTvxs4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LthfP309;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB84E606A31D;
	Tue, 15 Dec 2026 19:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LthfP309
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33ED31F00936;
	Tue, 15 Dec 2026 19:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361776;
	bh=RyvkX6ScDCKf/etLoVi9G0ltfYY3TkvmqPf0wLc16bk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LthfP3093BSESnqMRt1S4V6nZdDH8DunXTAmQcjiHzZUlq/nQT6BUoIEINDDqU99d
	 sIq1TSReJoDpuk+huu74W/Ar45LCZuFU2d+7XAnclNXNEMjKcz2m7jrRYK4zu1KC2C
	 uZvboH84w7G/Z5/f65zKgtIP+JT9EP4BO+LL93vkHeFGpO85Ye7XVrF0aQvEtKTkAb
	 a1ikzmeZfuXAWNFuoCGGBnqu+E/GmFgn7tAYEr61/bcAYSO2+euTgsf1gozeE3r49/
	 3nlzATftBZOIv0Yywsbj4PIdrS/eDk7Xwu+5+OLq07ISzaSumz4LjHj5VJrh1z/6fT
	 8gWixt6HlRhNQ==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204061123.2477233-1-irogers@google.com>
References: <20261204061123.2477233-1-irogers@google.com>
Subject: Re: [PATCH v3] libperf evlist: Update group leader and nr_members
 in perf_evlist__remove()
Message-Id: <179736177617.776202.16221940299269715459.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:09:36 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 03 Dec 2026 22:11:23 -0800, Ian Rogers wrote:
> perf_evlist__remove() deletes the evsel from evlist->entries via
> list_del_init() without updating group leadership or member counts:
> 
> 1. If the removed evsel is a group leader, remaining members in the
>    evlist keep a dangling leader pointer to the detached evsel whose
>    list_head now points to itself. Subsequent group walks such as
>    for_each_group_evsel() in evsel__group_desc() then spin in an
>    infinite loop.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


