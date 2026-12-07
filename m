Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628442;
	b=TYnApj5N50NH8O4KfQq4PmozL22QXx/69meNV+u86RHCzqEPa6VDVEIpnoKlB3Kkmmc5
	 rNQEZ73XbpHHbkLSz26FZMvPriMw0I6dGNfrc/ebv9dZadFibn2ZsTIYyp/FpC+Dicxbx
	 lm98ZVd5CMSHaivUP/7XMuYEY8H6A0SSSyzittlHZs509wtv4z81njgKfj/Jq1GeXK0S4
	 LyqAtHpvkdXpmb+FFVMz3Agv9e8S/2bjPX0sWd0yFV12ZNuAhm8br833Huf+UPe6vvm1j
	 9su5LaRvhe25GY5yW/DPdx/VLlGK5eKg5h3+hPExuNRtfnaEPQRVm78aaoxCFnnnXUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628442;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=w/70lQ8cfa6y3jaGiQyb4tdOx1ewER4pNNhJWgplRII=;
	b=PRDLYmv3qguy6xFLtt9OHiBy9lQP9e5tW2+VSxRjjSMuDpgD13INwRs+8d6M2zqVAA7s
	 Y3po5NOUVx1ZkWvVyIZShBq7tCay+RibPoRPuuZZGX456p9n3Usm+aiMwCwwuX812scuk
	 cpqkQkBFdnKbBzqogxwtwO3i3oAl+sAwSDgYD8xXtKs/0O+tCSLOKFQWiBbqVo0k3CYpj
	 J9VnLowoS2OEda+XxgeYZsnVKQFVGClwIG9NWAw4N36lsKGh9JIk9u1UKRhN+Oei3hymE
	 ci93WYoG7gcQYbTkDvptl1BKwd0UCYWjsjMxXGTwXDajiAYxCMKlc5/nMSSGk1uuT0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cENLsWRR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2524F606A321;
	Mon,  7 Dec 2026 07:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cENLsWRR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A4A1F0093B;
	Mon,  7 Dec 2026 07:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628441;
	bh=w/70lQ8cfa6y3jaGiQyb4tdOx1ewER4pNNhJWgplRII=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cENLsWRR9GeLBLUQvY7SxCVWaTSk3FqcpCxcl79CLebfwfG+AB3G0EUmcrCf1WuDy
	 BHD3YrBD/vbZaT1I0Sco0wCNwLm0ACWiD/873YLqMUkk7VLOKDyIB56hABTeELh2GW
	 54IhQuN59gaXX7E+1GM6MX0mGn9DsInTwjyuqSGlsomOidvspMFu7u84xI48PdrVhK
	 RyQiXn5yYcdonmOmVqv+Zib0Yle3udgYcJzXVtC559viFH6lLpFLtX7pUcnlZsALZP
	 thlrSlbf288b8opmNaZ32D8E4lgB9+vn/S05+uFxKoF0mDvmorHsqi6/3GWzTHSkpa
	 izjSRXsPpAk4w==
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
Subject: Re: [PATCH v3 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and
 FTC664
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
In-Reply-To: <20261204005905.29740-3-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-3-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:27:18 +0100
Message-Id: <179662843832.586375.16307107719286957378.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 08:58 +0800, Harry Bit wrote:
> Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
> cores integrated in PE220x SoCs.
> 
> Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
