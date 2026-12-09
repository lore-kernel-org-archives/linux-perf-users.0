Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841490;
	b=n2FYq+1lrUsLb70L9AZzRe50LBAgBaEqCVMYpLapgCei4h4C6jfiLM1gESC96dpII5ua
	 RCADifZOECPHN/S5wrmZmDVjio8UUL0WiVxL0LGNPhns7clKDvxlVBeHvycvy5S/f2PtM
	 fSVQPH/Zy7v/LnHRLpNfuZbLfqmzf0Z8KTPQFPiw3ORpGh0++XgehZ/CV9xeKwyQv6coV
	 gVpUzbraovOh1RoK/UXiz4pW5bxlcSVHNoJnSWH/2dy6jpKRpLYuk2Dlt2Pdtm6TkBCrA
	 kpJbVAilLkxKyQ6gIkDJT8zOIRT0x1lhUhzLTfB7Lu0ZCiJQglZ3qvcWk1TXl7whIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841490;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=OAvtI1icnQTxGR3mK4AK8dMU/KfOqCgEyQmzWxopzbI=;
	b=GgdBgx8GTkdMmMC9miArzYKwpdRzGibWVo5LVinOtpOS0hZBvc66zCvg17HelMFZSekR
	 +M/I4j/0yXslIcHemrW8e8OrJqPNto4NMMJXwAz9MkzVnFAxjp8txezuDt84qU6lLN4xD
	 hHHbJ9FN2cWTucbk8xT+vS+H8IYR3GhV4INqUbfd3Vv4x+7v/4UKHh/rNAgeZdwCS/8xq
	 7GSVxuo8qFbcw0Fdrkm6dUTSlT4jCfCa1wPBOq9G9jO0SdcP6lcbIq1qjKi9iopErBdIF
	 1dFVL1yEwJK6u4ol6AG9Spy3mob9mv0y36G/Bwk/zY22JtwUar3vQuTGiHX8s8SwsTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxBtGnfp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9447606A32A;
	Wed,  9 Dec 2026 18:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxBtGnfp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C68B1F0092B;
	Wed,  9 Dec 2026 18:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841489;
	bh=OAvtI1icnQTxGR3mK4AK8dMU/KfOqCgEyQmzWxopzbI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RxBtGnfpyJyjVRT6/Yh4xRus0SFnUO3h49Zg1RV+e3xHQsuOCTu4GszeXceDTyyNs
	 z+L65EAHJx+bxzFs6PdfiCOvqA0I+/JCN16WB/zDjeuS1VSon/YXQT24AvCgLoOg+v
	 vZDHUwLdut6Hx4U+NySGTeagPSttSzQ2doZQ7/PH1Q4JqMYAER4JbH8f14CO67yNqV
	 SFtUnWHEhTXc/7yUQB/IYOT/rd7XdlGAMBwfcs1fYbXT2hu64x5mx3/v1WucaNFT8B
	 d/dPfHjmIuppI0RdTXOyOYOrbrnPJLIAcqiOHg4PCU1cps8XJXpf+XM22ClYTbvAs6
	 ZQValiQFMMa/Q==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
 Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
 Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
References: <20261207025812.925633-1-irogers@google.com>
Subject: Re: [PATCH v2 00/16] perf test: Structure shell test suites and
 remove perftool-testsuite drivers
Message-Id: <179684148819.3979962.1693522704598761447.b4-ty@b4>
Date: Wed, 09 Dec 2026 10:38:08 -0800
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

On Sun, 06 Dec 2026 18:57:56 -0800, Ian Rogers wrote:
> This series picks up, fixes, and simplifies Red Hat's stalled series
> structuring shell test subdirectories into multi-case perf test suites so
> the perftool-testsuite probe and report tests can be executed directly
> without monolithic wrapper drivers:
> 
>   v1 (Ian Rogers):
>   https://lore.kernel.org/linux-perf-users/20261206192116.139444-1-irogers@google.com/
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


