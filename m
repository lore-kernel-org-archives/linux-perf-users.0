Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200432;
	b=4PXXa1Wz2fZEE4ciqhFiIAmTF/XgfjvBZn4p0E5ZUuGqdrMMkyTZPI9lFhcLpP7lbKwg
	 hAZz0gmvunr8hTCHWDFeM3XLvtd9dhwAXbWqkZamujDFANv1a4Aoo33duABZ1Ed5cjOpF
	 NuTs1BDXcfCrvsJnXhh5MZMi0UAQqSPGqJIeStVLn1Z2aV5APddAa4pCO1qa2pKyexNxw
	 XDP3pUerVwbugQgN4V/STkDgvLkmyqJBlpU2PTJoPLWK5bnaNtqrIX0hdhJGbXkZRgf36
	 3CHngfY0XZdsUfKjE7RBbzAHl+ah+5B/2xfFsPQgUiBE/AwAuK1IRl7bW5RgZqVhrzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=s+l3A3+jy0lVst3eUQrC+BFYxNnkwxN3bZ4RP3g/05o=;
	b=GBLq6NTIvASQkF+VJhfOTQXCGufJ52L1tdFjX9txFp87MSDfsNBBJI+02GBv71HuojlU
	 iV7TKwntq/KrwSS8PhHNkgyyTauR0X/C3JbKXI+PyUZrJqPJp9t7WUwnYlDT9GkvVPqeu
	 eVea0QiXbleUivospGPzhdp7Bc9D2aaP//7zXJHzqNAvfBUDzFCB38mHA5hxkh23xZsnL
	 RIVwv2rvwOq4w3yQsgwJCfE8S7eHnlW2L7dhb6kMoT6FshZAALaz2TYuCohOpJF/BX/zH
	 PsPEcfFRjoUQCays/Ows6y2NXsLaNK/0AUBQOI9U7OSKrUpfGpXDew4maQEzfWIGnAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boOnXfST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A983606A323
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boOnXfST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D58051F000C1;
	Wed,  2 Dec 2026 08:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200432;
	bh=s+l3A3+jy0lVst3eUQrC+BFYxNnkwxN3bZ4RP3g/05o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=boOnXfSTos+H8NF8zQSdcMhGxGKJUKubxBTSaJJqqloK54JhCF4kpb5hp+1tuWAEQ
	 2muCWzriW1Ai3ttBu2iTyN3UVlZgMzuATCzojj+FPXVBwigCiDjfbynzcaQclY37WC
	 HeoWsl56oIz/5sTozCrfhrnSYLahD5Fpw2NWXzXhnCeyV7lRq+gwPFQ6/V29Xm/y6O
	 BVmCB8Deh4mJDxJMaVL1Fh1DTF82NV978QAt4/xBR6aTZ986HUPojZ/hCktce6tGyf
	 j8u6H//CQHjEWiTkaWrpSuOz0t3w+UidDCuTVl+w3ahzMKiVi6f46xiiLi7Fd60h+l
	 3yKkQltRXqcww==
Message-ID: <sashiko-outbox-245211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] Add Phytium vendor prefix and FTC310/FTC664
 CPU/PMU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harry Bit" <idleassetsd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 08:33:51 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202083046.1330=
4-1-idleassetsd@gmail.com
