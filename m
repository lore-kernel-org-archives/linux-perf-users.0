Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524869;
	b=cPkkRBSxmwt4MCuX8n7OlyOfxeDDcS9dNybYy/nZ2KwUi/ZD68CPtKt2+W+9dfRGYXnh
	 SvE478V3+s4JPnjloSGsiKWC4szmSXeFB+0VGMbjeKVg2KwuR8Qus9oEDhJK5DkOqh0c4
	 AwCQ8iqZO7nyIZWhmcXSVKJHkiXNMVWkgE2HtqgGHZHGOfjfvZTb+sGMs5WVDocalzzV4
	 W42eN9hRfjvmArxNdS+l5YRJFMbGFu2Hj8K0YSOsEYLCq+qe3ntm8aixtm5zKnyE7kxeg
	 xmZEZmxqI4AHbNYnvTAyJFgrK1CqmdGgI32RCXVz6eomMMMlHiC6j2IaHkVsH2PINvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524869;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=codg/TGx/wef4fBFGxYKdvJuev5TCz3VSoPDPwii+ec=;
	b=LemLUaszLM6duV4nfaE2746NkdO82rIIP7hRSjwaTakldZPmu0+Cv8+l2Pb3qlCjllie
	 5x+gHXMzIboMUqOptIILbP1IgfaoUMpjq405auNGPXTo6bg8A3jmABibmuXY57ErKamZj
	 rFDQJyt+Lrudxw2cA1USOdN5/S1Xa90RnTEgEKsU0cj+FJOCc8K5nsXeXa+Q5P9xxHzKj
	 k4841ylWTXuZmgQ8lpBEApfy3Gw8W04ZXZ4Fk4LbXeky6Tt3HufOUZog+xIevgBvL8H6h
	 PPWqKingozg1MqwSxcQ9NLqTt9DanV1h9h+Rgrd+k2Kn6UY/pkcafFv45Nbq9DJZ24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZujIhCW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09353606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 16:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZujIhCW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E0B1F000D9;
	Thu, 17 Dec 2026 16:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524868;
	bh=codg/TGx/wef4fBFGxYKdvJuev5TCz3VSoPDPwii+ec=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZujIhCW6nh3nwJ5LqOJXxG9GUpe5WRdNarwhUhET0VGEuzDV6wwRWh30mxOL9WQDG
	 fB6rU1J+keUldNIDFQ3QLiYvLPeaQENtfLKx7IjHBy/sxbJTjbU2y1SdeImDwz9Tdx
	 hx/bM2ghqBlXuRCpVsZxQEgKkCnxm28QeFfZwdpObdULG+OrmN8J7NNtIVlcq9iaja
	 o8+hO0+6f5RlIovMn8MN3eqnJxTOEIRmhiT5mM05rweqXYJiHtUNhfiNJppzJg6lhz
	 QlB8x1eR9reGLRRub1R6slnN5SU44t74tB9MtF3pywFl5+iWHXBKoH8iM7QCYaDk6r
	 43hwFVUtu8tgQ==
From: Namhyung Kim <namhyung@kernel.org>
To: linux-perf-users@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, James Clark <james.clark@linaro.org>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Clark Williams <williams@redhat.com>, Leo Yan <leo.yan@linux.dev>, 
 Thomas Richter <tmricht@linux.ibm.com>, Thomas Gleixner <tglx@kernel.org>
In-Reply-To: <20261216014655.26066-1-acme@kernel.org>
References: <20261216014655.26066-1-acme@kernel.org>
Subject: Re: [PATCH v4 0/6] perf annotate: Data type resolution fixes
Message-Id: <179752486801.1627322.7487632191695873207.b4-ty@b4>
Date: Thu, 17 Dec 2026 08:27:48 -0800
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

On Tue, 15 Dec 2026 22:46:49 -0300, Arnaldo Carvalho de Melo wrote:
> A set of fixes for the annotation codebase:
> 
> - 1/6: split three-operand x86 instructions on their last operand, so a
>   memory source is not taken as the destination (gated on x86 AT&T
>   syntax; transcript in the log).
> 
> - 2/6: add the x86 operand parser tests, vmlinux three-operand shapes
>   first (pre-fix failure quoted as history in the log).
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


