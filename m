Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628594;
	b=TUK4Zoc22E1NArBPFJ725qljq0/WR6/gm3Gs1i82JfmYnR56hOO4n5BrkT7lT1gAGo0o
	 tjGG3ioDpS8IYxN7o7W9DwB/MKx9Lf09uUtghLJjvleMCEWCyL6TnG0/0eztXRpqGBf7r
	 wF7Py1wFwDAZ7r6DuRT1PW9bwK7HGFMaAKchhPT9m9B3X5Zb8XySWGCVdAZo/uSrlGFAV
	 Q/Dx2//B9XpKKqfYwgU4VGKuETwEltVLVAoG35xm/HDGp5Lj3cTCBA9N9QXTtMa+gRZzs
	 6xHa2JY6vat1XyX5tuXRSQivMZeEhMoYfvZtAb8ZOpdxWuvaTZV4sJ+0R1l/UE7hqjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628594;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=wp437q6sFCe5KAcjsmRw/PkbfX6qArGBh/hFPTjXd2c=;
	b=F3lN9neX3NvMvQdxVF/dzdjJIra8qp2fRPWSkYkfMPz9n2AOJtSxzHLkgNQBfDKnnbUW
	 r4BBeW4UtvYBB9Yx48vNTI9OBpeLzMY8Qmj2r6X2WLZI3vcKQtXhnk1RJXkJ2CXeiDa5I
	 TJdGEYMVgfg8Z3E3eg+JJThgvBsa7smKd+NwPKZDopOto2uWUMCtNsBhQwuyz2FFF2jxC
	 vzDEJPNjth0MthSbpv111eca+a4Pw3U3jrJtRR4jCcMhHBN9bJ6MfhDVBOkecxtFKZWdq
	 OwL49LFFsLpgb5jJxBN11efQX02G7gpGj7NA3X8p3psafGBLPgSfXybdOb64UUP+a8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VDyRvXh/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8E5606A31D;
	Mon,  7 Dec 2026 07:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDyRvXh/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384531F00A07;
	Mon,  7 Dec 2026 07:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628594;
	bh=wp437q6sFCe5KAcjsmRw/PkbfX6qArGBh/hFPTjXd2c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VDyRvXh/liKaWTwIRuL7suF7Vh55DfOWP6HNcR8EXyAHt9mYPCaFQgE6+Acc0Emwp
	 it9K5TkizBmMQJFisQjOgwn/DvxBEfUPWrhCnix/ZzrblZ68XfeLt1LR3REO5e+zpF
	 aqyibxGPl3A+kZLyYvDRRddmEB8/tKMrqzS9rWtKeu///cAztUsWXFgNnB8X3Dzn8T
	 j2Qq73lna3IM/VGldgE8KNPGrLdwYRwwadf3nAKk1DRqSQ13ZrHGLlu0d9FuqUCKDu
	 Pbh60Yth18doXzccgOphlNDCyjz3LoUokFYnrRznnSJc5W4P2Aj/B5mT9vGeuI9H4n
	 PDL8a7Kg+CYpg==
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
Subject: Re: [PATCH v3 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM
 platform option
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204005905.29740-6-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-6-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:29:50 +0100
Message-Id: <179662859037.586375.3418248842983907128.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 08:59 +0800, Harry Bit wrote:
> Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
> ARMv8.0 SoCs.
> 
> Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
> Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  arch/arm64/Kconfig.platforms | 8 ++++++++
>  1 file changed, 8 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
