Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305463;
	b=A/bvH5Qqgo9zlzK8vAxW2qviq6NoXlnipqog1ljsIT9BYTA0OnEPAm6u8+hSO09gIppI
	 HPh+XL6sZX7V5hI9xUe4zalzttTchyCwfDb/GquPYXHZNklMQ6XFC3xpQOEBfYjEs8zdJ
	 szRADOCL05uJKXTKQwCfg/+jv8HIzJNy3jTOkOGsaJTIu1R7EdenEliTJbsMol+q40+9n
	 EloQGLdoLuDB9SQUDLwY8c/wNHMKXKjVutY3hqk5XM4p5X7x+rdUuyAzdR2p9pyFNmQA2
	 FROAvFgSc4be3///EsO7iNSWqFHUr1x0ylwzCLwNOheWxQcynjA/saev6RtNwcHx5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305463;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=vZjbnMaTn8xzKfkNcvw0EdjygVuFtli/bL0NR5wVY2c=;
	b=oxtDzCvu5Xvuhi5LCJU1axbUCDWlPM+4FKvNeS9zF7YdNik8ydip/6ao+RwKxZ63r56I
	 oGZSa4KtoEhCUGPDfamGtGBCCUPFzn4S8pxkUOyDRZBACxAB284ximMI3U4mrWR1Nn55B
	 D3m+y8+Pz2ObOM4EPNn7P/15puYwaasjESRkKs4BCWnp/q+f3VPcysqqkeq8BDIoRtsu1
	 9qV5DVtbJB9eDeonmwRSzRUKhIHOaWC39NE80+7BdGlaAxovmVvKA4H+0GltnnfLb7zKA
	 6poc36tmdInz0Nn3mfh/ucFpCaNXdDTquZUbzi3azSoFEC/8jIGXGQxGGXlnUTw5IkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTInU1X6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB10C606A32F;
	Thu,  3 Dec 2026 13:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTInU1X6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2641F00896;
	Thu,  3 Dec 2026 13:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305463;
	bh=vZjbnMaTn8xzKfkNcvw0EdjygVuFtli/bL0NR5wVY2c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TTInU1X6p6k3itykBGtg1t1Kki5nCzZqwWJC/DKeSD9LgH/IGteAk5ncvtQkGsvgx
	 6TO9YmQpC/W52tNxsCaialf4F1kC+Q/Q2y8qBeIH6zex4Cw6tXJP7hinAEPwSMuoxY
	 9K77Avfjo/RWO6V8qhSPBEgu4fmMYB5dsvWR0R2zXKpoIkzErcxqEz4XLC/q31S/pj
	 JrYvORIjqG0xVSyKLzy9a63U0caDZWPjdmYF6/3uxmC7YZCSLj0BIiVcEo1ohVyOt2
	 Orqwyra3NffglqjYOvWdQ1R/20+IzjJbK1AgSwlHR5CuKOWAv5APNARJ+DsTeDlTMw
	 psIGL8za7VplA==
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
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: cpus: add Phytium FTC310 and
 FTC664
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202083046.13304-3-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
 <20261202083046.13304-3-idleassetsd@gmail.com>
Date: Thu, 03 Dec 2026 14:44:18 +0100
Message-Id: <179630545883.127483.8772627317509751098.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 16:30 +0800, Harry Bit wrote:
> Document the CPU and PMU compatible strings for Phytium FTC310 and
> FTC664 ARMv8 cores integrated in PE220x SoCs.
> 
> Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
>  Documentation/devicetree/bindings/arm/pmu.yaml  | 2 ++
>  2 files changed, 4 insertions(+)
> 

Where is the rest of new SoC? Soc and board bindings, ARCH, maintainers
entry and so on. Please follow standard process of upstreaming new SoC
(see maintainer SoC profile).

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
