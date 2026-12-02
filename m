Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226506;
	b=Xo4VfDlDaMj4PQU6ctewcyRqM2Tbh7PSEqUWqcAmphdufEd/J9z8gZlXO7VYAYpspDJx
	 IsjgNyLIN5teOfBYVEuA7+R8G6ocMdO1ZguU81w+mj+d3xemPP/oaWQLXSig3xYFetGu9
	 a0Q5MW0WEO9NxcqFEbvWiEeBdLYbRw1NCCbAisYK/b6F+ctPbu9ZuoQgaJOP/nPpbGAbx
	 g0FQmgUIPsUtVLAHzai6xTIAp0MTMtFYG24imh14IgNkaMqlsKj4JpBiQ9AyOynlIdmol
	 PLVEXexPpztrj7n9YHQnlROCZHOOWbryaxtCo9nSu/G9nGK34XiNfpDCIKpdnlJrvLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Io8tejX8mgYpIxsoFgyDvVRPG36Z+fEmVdNVgQKHsgc=;
	b=ujHScWiLIQT5ySoKwCVB96rLAwzk495H1pi+xtBC5NYobv03/9gnjEoPGJNlBC2pf2Vm
	 oQp2cGtrVN7gvh8JJv+jG5txnssMeQX1EhLn0F2ROGyMTkQOC7i9WoN7RhdMokwi/87i1
	 SMQy4JfkjUz/X309rGwtIaW1qmGpndWqtzA/aDpsOI8XrqGWM9cxOymp2KtsRr0G9q4pe
	 bwAep/sWmj411YeeuYRF9ku/m+MDaN6pUX+H4Qlb5oXuMzPlk2TNSuWjcd78R3V30hfuW
	 eORxWvgr32DzhE1UkehUoGctpCrFeO6CFJHfwR0OtHbXIrCmpplXDbDrb11diesY3Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dWWt/uD1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDC5606A327
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 15:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWWt/uD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0401F0089A;
	Wed,  2 Dec 2026 15:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226505;
	bh=Io8tejX8mgYpIxsoFgyDvVRPG36Z+fEmVdNVgQKHsgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dWWt/uD1+czOuY5DayJr5wGpruRnJdaJxc+uLYub5iHlk/h559f1d2xGRUAJq5UZq
	 OpvX4AV1p2pN+9YEW60hJL5Qugl+arshk0IF0lhAV6kkPKUvojFEu32NwW3Hpmdix9
	 73vlhMpJERa9XvlzN4KsMkSFofyT1U0rYHQv5J3rvIg6wUeMPYcein+i6Wnj8zR4hR
	 dygEA9cPPh3zFjHx60m214QZZcoCw59BMelVIZOTlLt9hjMFsUCrTwFU514SaQM8VC
	 4Lst914ZA3AEZsbOxZnIXGNIyZhNgwo8UwJ7ESD9/W86MhBdXMCzvpGzoGsJMrRQzT
	 kPv3TXHWFuf7Q==
Message-ID: <sashiko-outbox-246148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 0/4] bpf: Add log support for perf link_create
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Hwang" <leon.hwang@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202153739.57959-1-leon.hwang@linux.dev>
References: <20261202153739.57959-1-leon.hwang@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:48:25 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202153739.5795=
9-1-leon.hwang@linux.dev
