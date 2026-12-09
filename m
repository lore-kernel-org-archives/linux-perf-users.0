Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804216;
	b=ZpBZS/sU/dhJzbsBkQtzMH0X3sEMBwDIGWGlQWFMs5qxvmMQI8Gb5ZCmItdeTrq4661U
	 Gql8PMTxl1/cR9ri1mEeS/osdUY8LKZcMbNocYbjituJQ3BVpRXU5pMKQC2D3+6o1cRKM
	 Eqf4DURPmN8aXuLAgsL5v/6ihUuTaVO/yWeiFMtVzZJ5ka/AhP95FLjkkK1MjqT2Nr15R
	 BqCzt3nqSpVrPdvgrqflbiHmgnMn8PKr5YOd1nF4G1vBeoOQyQIxB3t8QA0BEUL1Nx0PU
	 fUlaIn6x3Kvh9VWgCrkFbOxbhdpYL62owDOXmv5KJnOgMQ1RXc/wRy2czDwooaD9Y3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804216;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=W2NAHQo19BMhHQuDLpYtri2l2QsYGk9Ks27/eAoaDRs=;
	b=IiRxTGgWo1AWV+6KBnJXO9sQfJ/w/BI6ehsht9qR9bY98bIZAePURqK1I3/sLxVaQNCk
	 CqkAQpHOnJlzRdrIYAQPphUp8k+nUtuKKtGtGvgkpYskClIiYXzOaqyro08+799GJiEqR
	 1pGSFynIqk4mU+yN1EDQJLvfwlDtQNu+Unc9jJIFui+2Q/BXmA0UY8N58FmmPrMSCzFre
	 1quZxN4wt7VfunrnAxpX3OkEttmGpqswDM9K1hhUIMcRmw6zHdm5rsPHOx/88yfWjC4JG
	 ypWWeRxPxNhp+o6IonAkjBR5AnYej+stTNEODXXXhAhhZT/Ryoz0yWY/XefSP08ss5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atyFPNZw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E852B606A31D;
	Wed,  9 Dec 2026 08:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atyFPNZw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856431F00A07;
	Wed,  9 Dec 2026 08:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804215;
	bh=W2NAHQo19BMhHQuDLpYtri2l2QsYGk9Ks27/eAoaDRs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=atyFPNZwSYlB28bZZ/2OrrfasNVG4Hxz6P4ZaHvHAaVAGhIYYL6fuWB1ZUlLMSP8p
	 FYc8vcz4CWzOswLiP/VMmLv/wcb/RnPcGeFD/jo7YHbHjMgsYu6Y/lCc6k9UyrlJ2L
	 z96vuPGIUupASjZdBPvlwdnDFzlG0Mfin2GTBLU/NnppmaL3nfwRj/cvP4+9rxKP1U
	 NqxS+RcaHfvEDwMme5NWYOP5AR6WDpzhLGXsmLfJZJAxPrvhZTalVs3I2FpjRAKIyh
	 5oa/ruRfAq11QWyqiV4VPfX1/GyPIHqG/0ZFjMMD7JJOZSMczxX8VeMsC6vAV0QjE3
	 chXYNrPDJve2g==
Date: Wed, 9 Dec 2026 01:16:52 -0700 (MST)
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
Subject: Re: [PATCH v9 13/20] RISC-V: perf: Add a mechanism to defined legacy
 event encoding
In-Reply-To: <20260807-counter_delegation-v9-13-58658104e487@meta.com>
Message-ID: <408a90ca-9544-1247-0505-180d9dbe6515@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-13-58658104e487@meta.com>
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
> RISC-V ISA doesn't define any standard event encodings or specify
> any event to counter mapping. Thus, event encoding information
> and corresponding counter mapping fot those events needs to be
> provided in the driver for each vendor.
> 
> Add a framework to support that. The individual platform events
> will be added later.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.


- Paul
