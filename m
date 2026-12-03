Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305393;
	b=hW4hWjaO7nkp1hhz/sC1epaW6/FiPEI0FV+F7oqeh5I/94iiznMsOEq7F+Vn7mmE6LZ4
	 EkaEJhVRGtFGvfIkFa5mIFFsDSZhvWJG8wOUMO4DnUrsRSxpo7pnrSOA7UbrKSy3IsGnD
	 /nyHHTPYcmhebFG9iYv+cMAbIy4switKsy80y7zeXt8Wt0U0a9wAv6U+NzbfC4LVCAvWW
	 vO05GaUZxNGU6Y8jagyQilTcVqXxxOXNxj/FpNggherZ09hXQGMY4bRwVo9ChDCVCASan
	 KZ/rXg7jvkHMcvfwxpmUD12toVq30uQwlrwvHfZmXSD+XkmloiU3abm4dhFxDXiaP7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305393;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=uNZS0SgJIvQMKDcABJaftPVRiONjRzU/b3YM/DCaE0s=;
	b=AlWO7C7GensFbImutlrFNMselq7eBC4AyPULzJrGiyx6Kmj/95U0S1TjsPxWOi7vAbIa
	 mjxrM9iDX8rzTbV4mTpTt5igvujuWXPtftxTykf8wEjMusstby5rOCMdQUunTQt/jQjoK
	 ZRp7FL3eNmrSR/iM9uZwIDO3eImE/WW88tv2OGeI+uSfVUnHU7XDle7RLB2MGoepU01gi
	 jV6/TL96xlcOUpI7vhWYCGlkSl717FhQdycl2zv5VRhlCFYS8mPDOMIwMMnww8uLSF94O
	 WYu6U+N8iwG7Lm7zyE9CW5yaifvvjuyQjQ4CKnl9e5RPI+meF5dH1hGsrMeK5kL/T4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVCaEM09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770B6606A32D;
	Thu,  3 Dec 2026 13:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVCaEM09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F0F1F000C1;
	Thu,  3 Dec 2026 13:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305393;
	bh=uNZS0SgJIvQMKDcABJaftPVRiONjRzU/b3YM/DCaE0s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oVCaEM096CgtavboehtHTiTKMpoRxqvwqtxHKqXNW2CpqixG3dIxOobK8FHfmWsvp
	 CTqpPP4B0lU5HEg952NKGBw2a47uaCFicMRkHzGRRyltIJXDI7mf21avojBT2O1o3I
	 xfeqWTuKzt5XDERDW5Stt0CJk4O9kigQcpWJGhOaja+A/f52w3UXPK28dgQiJmWLHy
	 aKS2knogKJEhNYOYA/0z2C0qnwyn3prNuGK0ntNynaC+E+hTaX1gH10u+QT+qjxGt2
	 z8+dfsLakAwHEEzlmLkT3JK6WmAeyJgh+9vgBDxoFZurOSBFdGltIwj2pTW+UsgJw0
	 lymc3RRAjsfpA==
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
Subject: Re: [PATCH v2 1/3] dt-bindings: vendor-prefixes: add phytium
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202083046.13304-2-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
 <20261202083046.13304-2-idleassetsd@gmail.com>
Date: Thu, 03 Dec 2026 14:43:08 +0100
Message-Id: <179630538808.127483.18060937510239159834.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 16:30 +0800, Harry Bit wrote:
> Add the vendor prefix for Phytium Technology Co., Ltd.
> 
> Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
