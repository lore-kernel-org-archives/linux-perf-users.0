Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648210;
	b=0RaLgq/cBBimVzoeWjYP1tqStShJUNSWE6jm/SFcETbILk4AhJFuQ8gM3iiP2veSYE0A
	 /CJnUrAL/GApdO1MOBJ5cl40Dwm8eSWbg2qBdTU52MjcE7uAZ0a2xmSotHwy52pZbGKFG
	 P5SCl272bTXHkIZ2kaccVkeSwSsYdyU9OfqbazaPbo/sYGerDUW0AHTiNn6Jt9lqIitPA
	 0UHsnFYYOL37gjujMtJRkWFceK3WX6IXLYR7m+9ffVMamvSS8oxZ1CcF+VcY4uBPVUQFf
	 QDCbweaJiexTvGslhOxc/gXAUUjRFYLb66pQ4crOCi8Zvli8wuqmLTu6jxl5i5NFTbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h+xQ4Fk58laWV2czqUUd8floth8z0nqlDdechPyHc98=;
	b=ojqBRw3MnumNOk1asOYxBlODyFZrT1Bs2zGqhaa9caLrbSKVNdB+0NMMDwFxVS2GIPji
	 Q14DFbZse0NEUXQCLj6AXGnAq1a2UnD7dE3iFSL0Qo85sC/8XN+eUOMEGgi0oNmoX6I1O
	 5e9v/6KWruptlEv0NoeshnBiOqanTZB5NZe21L8RZyM4ee4VNDwg9qiOV84thDLulCKCS
	 zAp8omiu4dh5CiAKb7UKW5UPG5vKXqA622cUTVNWyPDEoqSEu+/+aH1Om2h50aOg8+fWy
	 AkTEQB8PKQQU/KJemPESKItF3onKcrbS/LFAwoBqJaaZwErvywm9XKk7piAQ/SPm9cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am8cLqtL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2970606A32D
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 02:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am8cLqtL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2821F000DB;
	Sat, 19 Dec 2026 02:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797648210;
	bh=h+xQ4Fk58laWV2czqUUd8floth8z0nqlDdechPyHc98=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=am8cLqtLPatB1aph4m+5/WHNnIBgmfK6Ecoi4kQYEdFSa7kvb7ureNUB8sDRlZHOz
	 q1TM3vKixsvMvcRHWBhRrWdvdVthGyrGoe3ZbMiAZyEHJjqnUg44/ZLuwGfb6S/5Ry
	 DLFOoxZI6ipGV6fxgFk+qIAiZz2NvrLakOigsrUn1c/u3ITp200JYgua8iTKruu7or
	 2QblkDWfsHxa5I0tFghEf5NoBDZ5BQA1MPngdcmXPCmiFH+uSQssxqKk5kP60whNDh
	 kAVTobY61l3DaxTMtelx6BCVIs5dWzck/A2S1tO59ug0KKPYkvgeYJnvo92Ye7J5SX
	 1GypK6+pXdu5A==
Message-ID: <sashiko-outbox-278926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v32 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261219022742.2399117-1-takano32@gmail.com>
References: <20261218181712.1685747-1-takano32@gmail.com>
 <20261219022742.2399117-1-takano32@gmail.com>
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
Date: Sat, 19 Dec 2026 02:43:25 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219022742.2399=
117-1-takano32@gmail.com
