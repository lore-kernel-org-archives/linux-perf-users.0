Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404779;
	b=E6RgLMmVo/shp+FP6HC/Z+ZdVpWps4M/pB6yC//xonVDZJD2XypyV3Rm2zL3rwjgM70G
	 y6TGk/5PJXshfvjME68hyeeZsTUS3L/MSKpAKqf9dKLfffhkq2VXBWKP+eiIG8QaY11IV
	 mnUkyXs3rew4aH5zoIEcXO/FaYMpopy4Igkl6hrGueqHgPxlVLzzs+3AuDvE4oQxsECz8
	 +c7OGLz7/sk5NqFsMyOHWEvXF+Xicj35FtkueYvQdmwjcwEJhCHjmAspy3SzaaLKS3lvh
	 pShlHAAG++FNwBHcoybDHycvljKwpgWxW3CT/fPfbTYL8WhzEiIVVEbiz0MqAOpJkdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404779;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=yxll2FmdukFp70xQV2dXzEYfhsZnkHmcDwRzh1+TT9o=;
	b=4akstfQRvkoDG1nCTFZgolKn20ro49beP+XFuTnGkKD1oOku0I/8VxEDuTCo292WbdD7
	 oVBjVMMb2ahEkLWqQykLoTAPyfmZHdeCQvMlYwK8wa6Qe8uwfi9YEVqF2hEq3yt7LHBAC
	 IGeofD5GAALKUy/u+4reqGKf9YIruQjyU5OFeBA9Ezin1GJAQ29b58NJKQx65KSc4FS+g
	 qHXkepXHxUy6ybWPjYlFdUMjBehyOSDjjuLGPAONQoteDeUg+5+GJCcaVH7zwNjNI6cWb
	 SVfjn+6HSkL7Pg2udF6isKuWwxKNGVST4466K3zXu/lEUEjzL2AqUcOZFpMNHx/eEJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W66/IXd7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB06606A334;
	Fri,  4 Dec 2026 17:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W66/IXd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CEAF1F00A11;
	Fri,  4 Dec 2026 17:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404778;
	bh=yxll2FmdukFp70xQV2dXzEYfhsZnkHmcDwRzh1+TT9o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=W66/IXd7acgS5wq2vblqNFZFe4JdsJ+cbfmSMzslzOgh4rzCpXiwdZkCUtVzSU9Dz
	 aQftMcbF4/9anO1QGX/Qhb0nr4paLOgcmPpEmdZeapKapOU81UQe7jJc/gB568em03
	 DBF/ixciCTTneFO6nfL7cOpoUu9LTP9SAB8B0DZJg9UhpDNuUW7QLArqbp5Oe8gtb6
	 k2lcicy+vJED5QlUs2uTjxj5YPo0aMZmQUIS+g4uhw0BXBQPwt/TJnj9y+gr+XS65p
	 n31O1KCqgtGVWNoZR2HABxB35cQ7nbJSIR40OniAelEzsiHFxPBJ7LVFwn+wR0xLT6
	 LEa9ulOfyg9kg==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Sasha Levin <sashal@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201180855.740952-1-sashal@kernel.org>
References: <20261201180855.740952-1-sashal@kernel.org>
Subject: Re: [PATCH] perf build: Do not print PERF_VERSION with make -s
Message-Id: <179640477809.2874206.3557656150804994892.b4-ty@b4>
Date: Fri, 04 Dec 2026 09:19:38 -0800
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

On Tue, 01 Dec 2026 13:08:49 -0500, Sasha Levin wrote:
> PERF-VERSION-GEN prints the version whenever it changes, which is after
> every commit when building from git:
> 
>   $ make -s -C tools/perf
>     PERF_VERSION = 7.4.rc5.g253f86660c1f
> 
> Leave the line out when make runs with -s, which
> tools/scripts/Makefile.include exports as quiet=silent_.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


