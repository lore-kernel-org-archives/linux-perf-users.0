Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628675;
	b=VY1oaee12/HMaVe9+37KzeRXo4tnQc4JNctCoQv4Euvv6YdZgWTo8W5sHsvTEqXCY6HT
	 /wckd22T08skKBzj/K//4hhIZNcUymIyMb4+yePjXfbeCykSeVqRZTBSPICLyKYKzlztA
	 HbiQq5q1w7ybkbxdsoApTajXII/Lklf3p92t037xMShyMrn8wkVavPCshWOXhwoB2VN51
	 171HmzdN7EL+3Q9hPMOZl+Oenr73467mQjWassAHLgoUZ3w8T6Jv3CvFNhuAg+8WrPUaq
	 2zrWrpIZSFCcqoLmzgVYK9r4Ofg7SiwTSYPGGjE9B0v/2iR/EIszjgnOP8e90/LdX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628675;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=gVqN3yRJSzS/UzDw+zp86add0DHU59ogHCNTIiwgp/8=;
	b=TKAO/i9AnXljvjgNcuw+1tTHrJaHl+aHPPFYdHS5XZ+4kNhV2IgCcA55elD5moaydSkN
	 uwpCEFq0XAk5ZGj6401PDJ0eS23HujYjSHni50HcaXQLXrLLFZR415no5B0l9q83ARSGm
	 F4J0Qw3W9eaKKnl5fqqAFd56YTg2140jDPcKCBr2rvGaekdH2IVv38S7Rwrq5KFrIb665
	 C4Uhptrkyg3B0/H7HUcyPMSEvGbSqqcjtsTRhB5Vb+9hBIO4rKzAdFqRvxfsLYRXlRbHC
	 mxtkwICpjwDnjrZLeTZ/mljXaWPI1Mytjbc4MauRAjk+qHQs4kRfvMHg90wWVKN9kFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iijlr0Bn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28691606A31D;
	Mon,  7 Dec 2026 07:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iijlr0Bn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35451F00A07;
	Mon,  7 Dec 2026 07:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628674;
	bh=gVqN3yRJSzS/UzDw+zp86add0DHU59ogHCNTIiwgp/8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Iijlr0BnEfuLlQuyaTSy9BWSh7d+lyhDDjbscOqWTafQkcUoWSG819xYgtwdbbGT9
	 dF9u7S/czZtjfILa76weXHKfhcZwKKcjkRIMsKH8BZ9UFDtiE2QFdNi5SlD8gKlyS2
	 q3iKADBwEAfw6/SDF74z9hEjoEmCxgkkD1ti84tiz01+ye31UsDGEtkw27gJKzryWI
	 Bb/E1ZkvWse6EytwmZictESllPhDoomnUvk5uOFZtY3cAFEheQJHirBVxBDdbVipfW
	 vCdnJ+iQgSFcqlo2uMDeJorB3bpqQ3gXXO+9Qh3CKGSxjzbuoA9X2c0H+681iYlPzV
	 DPXNjh2wswHkg==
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
Subject: Re: [PATCH v3 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium
 Pi V2.1 board dts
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
In-Reply-To: <20261204005905.29740-8-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-8-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:31:10 +0100
Message-Id: <179662867069.586375.1845603699771499087.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 08:59 +0800, Harry Bit wrote:
> Add minimal bootable Device Tree sources for the Phytium PE2204 (E2000Q)
> SoC and Phytium Pi V2.1 (4 GiB) single-board computer, describing the
> big.LITTLE FTC664/FTC310 CPU topology, PSCI, one PMU per CPU type using
> GICv3 PPI partitions, GICv3/ITS, ARMv8 architected timer, memory layout,
> firmware reserved regions, and PL011 UART console with its fixed 100 MHz
> clock.
> 
> The low RAM bank ends at 0xfb000000 (omitting the top 80 MiB of the
> 2 GiB window, 0xfb000000-0xffffffff), which is permanently reserved for
> resident SCP/TF-A/OP-TEE secure firmware. The two explicit
> reserved-memory nodes protect additional resident TF-A/PBF firmware
> regions that the vendor U-Boot does not inject dynamically at boot time.
> 
> Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  arch/arm64/boot/dts/Makefile                  |   1 +
>  arch/arm64/boot/dts/phytium/Makefile          |   2 +
>  .../boot/dts/phytium/pe2204-phytiumpi-v2.dts  |  51 ++++
>  arch/arm64/boot/dts/phytium/pe2204.dtsi       | 238 ++++++++++++++++++
>  4 files changed, 292 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/phytium/Makefile
>  create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
>  create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
