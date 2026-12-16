Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415701;
	b=K8gDEok2gxjVuZwC9wkP3pX5hM1XDGFtghT1ae+hckIiL/LK04TXRBgnF4H1L39nPuIo
	 8Eu+usXOCU3CHHhnGXROZFYjbbr9r7oonU5b+JNDc58tSEjMTY06JYvjBbValonYYdq6q
	 g5FvFAXtvl1OoL1WT4MJX3FMn40RNAKY2amND/PSbuNwxiCe7jFD/BaFjRD/sQXAXYotb
	 3OTWURjRMCWJCUoDttaFbFo73gSepHnNMSqoMmx6e9z6Iqmem79PTS/Ix0TnUmT+b4Z1J
	 O7+lYpVkAFFs7m+Z+YOCdDPYz3WgHOTImtEWoNr9vgM3GZT611CkjxbGAXl320OClVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qWKkBK36YjXgl2IkRRYsNzSwVbAIozOLV96ya97PikI=;
	b=W1rAXrElqP/ASjAaZ8ivgYM9jfyoc6fLlKObCwe4pqMfrbTJiYDqxzn14zNaQFfsXiTX
	 14qUYMOJ3+JqPTAIpebEtigLutoeMmwaujKvFeWXpuQArQkK4DdrrHFFQR8wyTsor6zhW
	 SGSkpKptp5NMM4Hkpxpqp+dNbO/ftV0K/jWlGu3bk2TWq7yyQHk6VBROYCBepeTtcY9/t
	 VdV0g/G0KvV9GKDBXxymbDv2r4iDw9M4fjkVp/P4XQqUzPFz5KHhzN0eWcy6EYX+C5Xvn
	 uqLSo1mBM9XURZlyoHEfKJDIzCj8vpx2WBspUTjIcojBQLjCjr1XIJlMmGvRZaWCbEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P9Td+/Mm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2B9606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 10:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9Td+/Mm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E121F01566;
	Wed, 16 Dec 2026 10:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415701;
	bh=qWKkBK36YjXgl2IkRRYsNzSwVbAIozOLV96ya97PikI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=P9Td+/Mmc3DnOBUdMKxq9j3NV+9qnxBvlwHV9PuKSmxpbMtLfj7hWaIsNupZ5RNZN
	 U2WT1ylLZxq616+dOsxjR99AsU1k1VSgqVVELwcmAY+Sulp2xR8S8iXNUwkAaDfnIV
	 6Vf2DxfHZXqKEVqV4U33A/XFCh7DXE4uXHCxkBdpSjic9EKNPjTeA0+nZ8pZnQv602
	 SqJrPNLU/rN1UckvFWjdQbJnjNryVqGoOzBB5M+R8j7EWqbOjV5plPlBRiSBlBitE1
	 F6oo9m1JCu0IEuLpjvkUnkH0jD98ivx1j/Qgnyp4z4J/hrohIWGdHFWs4NbTR5ZzfB
	 /lNzigNFOpMvA==
Message-ID: <sashiko-outbox-272702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v27 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216095200.2230078-1-takano32@gmail.com>
References: <20261216042858.1914294-1-takano32@gmail.com>
 <20261216095200.2230078-1-takano32@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:08:20 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf evsel: Handle a group leader without a descriptor"): 1
  potential issue (1 Medium)
- Patch 3 ("perf stat: Refuse a group mixing tool and kernel events"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095200.2230=
078-1-takano32@gmail.com
