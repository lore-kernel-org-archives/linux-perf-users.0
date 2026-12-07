Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628683;
	b=hVgQXW8CIk/F4R8KYTKLnOUE/aikIygelsasX4qbfXBIB4nTQrGWIclUd7Jnogqcpe3y
	 t6jzVrDVQLGaenqxMTn8p7uhEJaPmSpGLS6v2MYyJ2RFr3ojCHPMh1EisgJ0TKp6IM6PN
	 rzS10RF1/T4xoUANrFEK7XU1lVZ5wiUuNefWZCesJZK1eZgMss8/HtRYFYYJz7d85s8VN
	 F5RKmg1ZUa0vPoqlHNSyjnj2b4ILxdLcB3cqwtAEYa4TIk4B8ykOxSLJLIHJ3t1hU9Kbf
	 PtrLM4p2rP3MdX+/iXebNqRHNk0IHwcxTz1oLPjZSfPa8twzEtPc41QlLIAeBMYWOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628683;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=X5uQQPLUeZK89Chf/wWDGMWQZaLI2KhGZpQHLxCeXg0=;
	b=zq4RZPFMFRG8ckwb4byn6DNaWqzu7Q3gGTLWNMUA+EyQgd9YrwwA28T3xMLfjyN/M5I5
	 BR5ucKuWYT4s7VbuXYTePpZZeK7Vd9EoEAR/EISZTozxKEeMFG5bWFfSqYnceouHfr5Te
	 HHI9IkzT9OaOgloQSB9hTKsEIIkKP+wbFAB8fi7Goq6yK6angAI3EONuH3AHSK2uoZvh5
	 APNz3Nrg493l6dgNwLUMDk49+Gyj5f2WRxvTh1W9X9zUW7BPY3aCNWVMtFGTpxi7zuFO7
	 1C0BV9oAjYcIzhAEUY/ujjsm3DBLGID2puJ3EIlhrEXHj3+9Iw74BsuMs0gelogp5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyzBDw0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A01E606A321;
	Mon,  7 Dec 2026 07:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyzBDw0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3DC1F00A12;
	Mon,  7 Dec 2026 07:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628683;
	bh=X5uQQPLUeZK89Chf/wWDGMWQZaLI2KhGZpQHLxCeXg0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OyzBDw0HwiT+jURQ7I5AV726HiZPehY8k8tL564QijrZY4igF/A9KhtJY5//poRQU
	 xCTb/8baZ+g/1oetzCkQXIuF7lyLV5tkra8O8ZFe3EQP6wNRThDySvvCDHTRC9FSmh
	 fbCG75OPZlZsHZZ6YLTbwDgbg2j10HmAzdSKWm9ZwmOZMCPKv7EjpJ7LCRLdhKfe0w
	 GqtSqD33+rku1P8PbheLqNTm/3AUQYBUcOCVcq+t2YmR+qoJQ8+VitUb8ROuWTZPrX
	 imD7ms+1EOwDcuHEWvA2qPDkypJpH+xOffFwijZnWUMzuVcM331GPc78O9xJh7gCmJ
	 RO2pIr4ykLSrg==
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
Subject: Re: [PATCH v3 8/9] arm64: defconfig: enable ARCH_PHYTIUM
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
In-Reply-To: <20261204005905.29740-9-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-9-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:31:19 +0100
Message-Id: <179662867949.586375.16910791634332455491.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 08:59 +0800, Harry Bit wrote:
> Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
> Trees are built by default.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  arch/arm64/configs/defconfig | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
