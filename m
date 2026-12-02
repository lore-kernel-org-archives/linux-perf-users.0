Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213996;
	b=pa/adhLSNSFpxM4Pp+jtWnJIIGx+INHAPChj5IdlY4eDmUKsaJQhRpnBxqtQjudWYwZ0
	 F8zMqaA6ySOHoJ2gUoBTTWcw1z3Sj684JVEELpkih/G4V30wpUiCjtGKhomfDQrkf2Ta/
	 WtLo73TPUAEtbjRmynQfLaFq9HAPCZdjLdO6MIqPC/j5z9lxzUTn6KR0cS+Ccpe41HjN8
	 AnMFODTkRPXqbfM51bbJcCA5eNjJjy5X9iu5vNjMaYRz7X6HY3Nr+Bq50fAlghfBmcSnc
	 P16k3Hcrj1t1+q0SFj/veUul6mclc622S2pmAl/X6dMFpCGCrvTAiLp9XCuDzaV19qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213996;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wt3+KTAoV45KRbEDRQiPd74T+MThj/hpydBg8UAYouM=;
	b=FroVN8T8a5VQD9oac8ZpxjcruKAopp72w7VyOL8+hVeeHJZaxR4IHfgjSKx4ISZRKE8k
	 ZmyuqASefAoBZYeT9h5EEYI3YYK7MjieuGsNrY/hleOTQIxvajf8Pn1nLFtp1Nzzr2s9O
	 OMcD6f3GrzO4aDo1TbGcxqlw3XXUSM8mPF9FIqSXyPMbnRm/kn36C+4SQ3dwxZiGlPWHe
	 VpkcrkvHDwTYVlcyehxVTea13cxDXvpXgxNcAErqlZ3qs8yXEDXUWGB7hloDNGCapG314
	 XhJA8WCpEJQOUtpuRDv6XNfxWzOcivGTGvdT7dtZTweks/vSXv/N7namEhl2uh2A46g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1HS7FtC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3F7606A323
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1HS7FtC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B5D1F000C1;
	Wed,  2 Dec 2026 12:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213995;
	bh=wt3+KTAoV45KRbEDRQiPd74T+MThj/hpydBg8UAYouM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D1HS7FtCboilChfdym9AWZRw/e/DcYuv0B38UD92YcTA0WvokTp6ekiuL9pd/fXJc
	 DR31TxRbEB9XO0ggHp0XjmNFRMXkypVDz1GHoUCsmk0rzdMvT0isqR5JvPUStAUwNb
	 eeMxhD4ACdtSVeE0US9A4hQ+kxyblgvm+vEdau3cntGZtw2LtfV/oahE6VjT902LNY
	 uOVggD9qRsAxTjvwVxXn8CcSpFuQ2DRb8yie4xb7knAvBj6eBrKBqmACbzlpnAr2Wx
	 03ZKMEp6h1Fx6fJEBowe+thb6H8KVcs/+PJMEZBgIxK0J5bOpFprV0TiUbLq//+rZ9
	 eK1vEzmm7wSXw==
Message-ID: <sashiko-outbox-245693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] perf trace: Improve augmented buf output
 formatting, fix test output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Pazur" <mpazur@redhat.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202121622.30071-1-mpazur@redhat.com>
References: <20261202121622.30071-1-mpazur@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:19:54 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202121622.3007=
1-1-mpazur@redhat.com
