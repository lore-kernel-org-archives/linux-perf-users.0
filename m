Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575581;
	b=LYp8mCR8X2Okkwhoz1nE4l9Gp/ABkfozSEf6VMdN0/KyDIA7nyYQgXEg30ao6Vyw7EtB
	 bWEiePcAna7d5bSa9tPK3Aa5CLlRoIYO2peLhBLXPozC6fcW93llW3RJ1HlhaWTDOTJQf
	 wJ+kZif4Kifp9qxHx54pIh/yOkZXaKXU0giXw3ea9dULNrJW+CRKb65N/bUxHEiINDH5X
	 ZiGUqYUlWQClhPdc1VZRvaGjTsaTm0TeCnoIHAFmpPgnTYhxR06qPzW9afHD0MSlxHje7
	 6A4hNiCSS5Lg2CwvCEyf8l/dgYE3SpdlCmvcFyHzH4k/r/dUUCFB4uZSobGe8oO8KMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t+3BD7lzpbBntcZTthhCKswDEgMd6P6N7pyFhLfkiT4=;
	b=3//2krWiRsXCUE0+1aJbTwzbi2nRMsfk+RffeC2ZUEgaPkIgkwEPKxyux2QEut6VzirR
	 q9PWRhyE2/DnL7+k2xI8Ilgs/VmVOKOFnuTgSLUixjaHhnBv0p8Jb1nx63MPu1tJ8M6Nd
	 9zDtRdMQxqiY8As1m2jdEGhIO4yIU/FIrJZDiExfMyxciqmKyS9/q7e4CanmLKw11Tncz
	 TpbhsYGFZ9ZV5dRk6hDu78Rve7R07qnUJSPghw8bsW0ZITkhUUccBX4GOtZdFh3cnINBy
	 Q9TWZztAWpku0xWMFSvoEqm/OVhPAn76FhZM0DUyN79p44AHzsip/w7sQvImOaInxag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qkga+ihi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A361606A31F;
	Tue, 29 Dec 2026 20:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qkga+ihi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665E41F000D9;
	Tue, 29 Dec 2026 20:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798575581;
	bh=t+3BD7lzpbBntcZTthhCKswDEgMd6P6N7pyFhLfkiT4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qkga+ihiDxcFvwZ0PCv9QCEGhPMgDFZRfDaGr00ELI7MEcltRWSw93ZCeeqlC8TB+
	 +++far62sygW7S4PPsQtJ1zV64QX/k5fwCdTWmdenUdpRcDIZEpDkQVre6jLiu4uk+
	 2Hr+kgU9R5OxWpFPXosCtK5NohZj//RRKQQB+AIA0jxt1QWgV8LAcp3H8CKGSjPq+G
	 iSUrU5b4yy1SGkGwjlhlo5qVfIL6EHY9gz23jZFqkcUFuJ/EWx5b/ArZ6cr+glsIj9
	 DdxXTmEzEExJLlgs0i8nipMvOjKv4DT3PnVVkSMrDAOhP3wfoJcsnv4r6ypQJzOms2
	 945F7N7NOfHvQ==
Date: Tue, 29 Dec 2026 20:19:39 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: Qing Wang <wangqing7171@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Sean Christopherson <seanjc@google.com>, Kan Liang <kan.liang@linux.intel.com>, 
	Mingwei Zhang <mizhang@google.com>, linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf/core: Subtract accumulated guest time after guest
 exit
Message-ID: <azQV26hzaOS-VrK7@google.com>
References: <20261204073206.3395313-1-wangqing7171@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204073206.3395313-1-wangqing7171@gmail.com>

On Fri, Dec 04, 2026 at 03:32:06PM +0800, Qing Wang wrote:
> After perf_put_guest_context(), is_guest_mediated_pmu_loaded() returns
> false. As a result, __perf_event_time_ctx_now() does not subtract
> accumulated guest time even when exclude_guest is set.
>
> Fix this by subtracting accumulated guest time from the total context
> time when exclude_guest is set.

FWIW, I had posted a very similar fix (including WRITE_ONCE() on
time->time in update_perf_time_ctx() to pair with the lockless
READ_ONCE()) as part of a larger RFC series [1], along with a follow-up
to avoid subtracting guest time for events that keep counting during the
guest [2].

[1] https://lore.kernel.org/r/20261124002303.1785363-2-yosry@kernel.org
[2] https://lore.kernel.org/r/20261124002303.1785363-3-yosry@kernel.org
