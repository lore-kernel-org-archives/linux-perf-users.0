Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613565;
	b=oyu9HGl5kRebJ5gWpNmNhEVH4Wevx9L9skibkqOQKBHm+67is9sBMZXuEfsthSzcFD8A
	 uw3XcidCzrkowKuGLvZyNvSTSoCTaYdlkg8u4rbZ1jnClA8x/r/5vx+7eZl5ZO1hZ2oRK
	 p8GsBrUilvK7kb7/5oMLNmVQVj1r8HLd4r2HVAVq2VIe4rU/xB7EBndsRPbUqjmJYIfog
	 wn/5wzL9j7SqZ1ghTJzedD0kStq4ch9IhCz/9YEk2cnmEI0VXZ2/vjLGOlIlqcEm6U+C8
	 zXtJKV4bIKOrs9KBDgn+/Xotds+wqGk2CdPGgsMoWJRJJLkgNkxr37eaNT1qMVeoHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6sya/mE+SYQg8ToSUq8bmM22hFbfhcO1ka5QmITMRPY=;
	b=hFNcKeAsuVvJDF/IUf9bofm/uAfpYwrqE2rF05Gi7BZnQJWbB1vIXzIQx5D+uTKA+GT+
	 cjTBPeGTQGTmkC7+hnZg7A0L2VgxB6bTtpWEM6zmxS1h6RBJvfQbepKcSiZtb1Iiz46Ki
	 imO7qR8o2zD88BCCbNhyfSq1C5AxZ4MbK6G+TIGouWYwgnw8DNUiM/DpAfMaZ4VtyNTPc
	 WBOwXwPnAkhuOMbZxUG9pxzx+eSz/HyI/Ev2uHp5w+awZwnUXAEwBphRj9778yij84ZoV
	 54WTw5L95f9TcObd/xYFfkNcNF9WYdkzrTi9w8yF9MAn18kfRtHOrlaDYreWsJefgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e47075hp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E7A606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 03:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e47075hp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619531F00A07;
	Mon,  7 Dec 2026 03:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613565;
	bh=6sya/mE+SYQg8ToSUq8bmM22hFbfhcO1ka5QmITMRPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e47075hpBhjr+MVeWW/l15/+FGbOM5JTMGiac1FlD3vNcIRQEVoUv9XLPZUutWbFv
	 7fvKsQFHyIGgQ4b+SALRvI2cX6FSC52/owwa8cKvWBc2wgU/btXsNAimvoGKbNeeZl
	 gQKn/JoSdZjk5iacMYmD40WuOReZIw6plYyLUcVEPTRfk13U2voVYqGkhTy6o4Hq8O
	 BUuHDiDLMoI74olG/nXXcCmYIhsheN4OrUfq49hfBjBv6xipB2PQutcQDx2EEnWK85
	 iOvoPMbsMz8n2OO2jC+zXFgPPk46WxUiGZr3N4bA0P6kP+qReSo/eeTS5G84RvlI1s
	 W4toQJaTMtfmA==
Message-ID: <sashiko-outbox-253199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/16] perf test: Structure shell test suites and
 remove perftool-testsuite drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
References: <20261207025812.925633-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:19:25 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 16-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207025812.9256=
33-1-irogers@google.com
