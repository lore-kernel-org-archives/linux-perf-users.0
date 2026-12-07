Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628576;
	b=WS5DYKOkYXQnYzrhWHMqWf0SxaUu/SDhuWNyzpQquzcDLYRcnMpGOLV00El7ltMfGdDh
	 Db3OrLtuaxCLiIQqSRVpsUajXcL9JgbPJUmsIwSAxLUcq0dCk0P01zJTFlFkPbo4z7oOD
	 MIgpmV8ZbxdB2C2O6LzHWQZEXxjPWSvdpEMLVOGZTHoAlgUZRL+ojWmNQnkXISQ9dNpbj
	 rkiBSNwolYfurMwvRfGV+gWsGFZLUu/7+rL8DnSkNTqK0ZqbSoHAcmmV7kxi+MuMhHxcH
	 pt2FSShHo1JnI1x1WbvZdVySG72PcjwFzEVqQGQIOU5EqO40hzYKSbaPjqioQrPANLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628576;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=bGbN09a0fRgbxjlmHxRGXKysswBbKRdc7OgCkadhKRY=;
	b=mK4ZVur3c1OGo74liShc2weKaETPYNSfC6ouegc3entKpIbTBp0doLElaIRw20+8f+rN
	 Ik3ZOd9YWRMDOkPfUzenfxRoKCzde+0VPHvIfE8/9tShMSUIgokQlV19mBFP8AN6kRBba
	 aAgZoDMbPX7FFYHz5kxHsj8x0dmvfoBWAQiE20qRN1bL0MYl/JzKuprU++V5EET/9+YSC
	 fZp+F+rtrhaWRHqZZqLw6fqDYgTnhUUvFU+NsdILYvb32IveNfU45rLwkfIfenBy1faov
	 MNnCXfqEjKk7xv5ov4TvVbCYieUPiXoRvaz6MPIA1ekqYpHFns3hHkLsy/xX7EZcgZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I0/j2ORM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821AB606A31D;
	Mon,  7 Dec 2026 07:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0/j2ORM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473121F00A11;
	Mon,  7 Dec 2026 07:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628576;
	bh=bGbN09a0fRgbxjlmHxRGXKysswBbKRdc7OgCkadhKRY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=I0/j2ORMb5QGF8guAdIYs5+Db1MzvoPZX+xIool9km7mjrpzJXx7ISmJK7miMBBo0
	 Z4uqELtywl8JuaqJTOyCthPTrM1zilovKBKxTV0tO/INoaLLYZ+74s/c1QPvU8iMHu
	 /wDeKjygDl01U/ugdKtJ+o1qI/Y5It6lUtc9LOVf1JMqNuYudP/JoN1OmRsEP07e4+
	 3rP2jit0RnbXFTXc6ZVzWWUxsk457nPfhmMeVvgFNBQTNEkP1A1pWgtCe9Q04s/VGc
	 yZ01/94GWzUbRmB9Qqt90gr0YZCNjKv4rhkRI1a/UrJbLLFG3LEotY6eua/v7eOksZ
	 GQCYQkhMJXqsw==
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
Subject: Re: [PATCH v3 4/9] dt-bindings: arm: add Phytium PE2204 platforms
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
In-Reply-To: <20261204005905.29740-5-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-5-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:29:32 +0100
Message-Id: <179662857238.586375.10355545428175079731.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 08:59 +0800, Harry Bit wrote:
> Document the top-level board and SoC compatible strings for Phytium
> PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
> computer.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
>  1 file changed, 24 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
