Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804528;
	b=M3ahrMlQwYAXwolDz1wemr0ADkHf2ZLWECm3ogLM8oFwiLqkX/UAG11ZegxR8p8IegXv
	 +wIoU2jtmViK0UgumF+fKBBKeiHFs1Fgh0s8HR830/nqKmHX6BDODkoYk72vdsqD0Burk
	 RhSHHuTsSf5DgBPr7XpXGLLPIXIn8qLKelXznoBLVmSQijvjlAQMx9T+RJ9G5MxWL4sBn
	 JOAP+pAw8VzjwYjxhPV7NnqBiSgf9ch7uAga4mCT4ddfEzrR7HxUxTrhy5RfhQEXA6bO/
	 uPklcLmvHESXSBS5QS1fq+5GYASUgLLOxjTIWlkMFZRUrKLDtFMAPUQwtlAgQx9lSpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804528;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=FInGvUw9SKastPdx2te7OzxCfOLMUafBpciNYAuCwpg=;
	b=0QzO1w9P2k75dqp/Kup0m2qZEz7iyhdfPZZBFu5j17XOagX04ZgSUgIXcf4DGDS5GBVg
	 xlLgooAJS2H8PvIMxHCZXENIlM+hM74mqlfoKBiWHK/0gwnIM4KFAUGy1Bb/6/n7jxKSL
	 7fmJfwHP19Lq3BtYnqMWwiUT7sh8Se3dzBQwXX7ODCkfDUwsNueMCh2LhjXjAFwKLu3nB
	 A63mlWJ+wXYJWjxp108T/AuYUJknievpmjRIcPm+nGehrURo1Kj0qRlLNpMnhyP9geMEm
	 q+s4iiF1fHRNUXSbUDpy3EzY4X06l0g/9eKJ4U2mRfQlKR1Iq+4RjiAdeFu4iPvhdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAzFEXPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBFD606A31D;
	Wed,  9 Dec 2026 08:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAzFEXPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13C7A1F0092B;
	Wed,  9 Dec 2026 08:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804528;
	bh=FInGvUw9SKastPdx2te7OzxCfOLMUafBpciNYAuCwpg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=BAzFEXPg2A5v3nkr+CuwoxpkcF2kBdthOMemu7COfUXtPaIB1k/hvwCSFnTiRnXrP
	 XfhYSJEKNlONrYQ8/uzjY+M9chYgJSBAGyVYFQYQGxqarfkzWgIFA+YD0UmX5jPGrb
	 lhdveRYLWJaNyQ3xyLAUfcmATzQVbBPGJLv0UxxRhz9PewsyFzIwwWoYUXYq26K4h1
	 Roy82ZuIoSVFIeOU0x7yF70gCEFIZEBZD+eq1/tEdlMLlUbOXjIByKAU/QDnNSQN5i
	 Yk7vIErqfmyeaHiHBkuEAEil/Ez53QGoKaqhHq0HTX4MAHigrGySw+hzhFr4heCxwk
	 UryyQm5c96MqQ==
Date: Wed, 9 Dec 2026 01:22:05 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: Will Deacon <will@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
    Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
    Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
    Krzysztof Kozlowski <krzk+dt@kernel.org>, 
    James Clark <james.clark@linaro.org>, Namhyung Kim <namhyung@kernel.org>, 
    linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
    Conor Dooley <conor@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 17/20] RISC-V: perf: Add legacy event encodings via
 sysfs
In-Reply-To: <20260807-counter_delegation-v9-17-58658104e487@meta.com>
Message-ID: <d895c1f4-712d-b700-5e86-814c39c69f39@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-17-58658104e487@meta.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Atish Patra <atishp@rivosinc.com>
> 
> Define sysfs details for the legacy events so that any tool can
> parse these to understand the minimum set of legacy events
> supported by the platform. The sysfs entry will describe both event
> encoding and corresponding counter map so that an perf event can be
> programmed accordingly.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.


- Paul
