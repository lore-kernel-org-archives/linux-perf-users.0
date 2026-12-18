Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564528;
	b=r6Iir6R6B42IasxSWXzZRqisRxT5E9WrqZRPTwbshbDP37vftGJLA2wYlAJvciKWkq9+
	 bN5C2x6ksKjmnTgxQRJVykUBjaxcl+MioGI0ezwOkcKcw6/nYaZaA007bL26ZewQxj43Q
	 13waHvbuMULz+3uVX7+NQ6mmo0XT9IUs3MQtvsC90Sg8ewDcjWXOfQWoHefoeD7OxHUH3
	 TVW6ybnGELN3dxLEksZbAqkcvQiQZpi+f6WPwkkNWbzGNwqONQH9NDXVcA4QCvhjsNtAO
	 pzo1eP79WB0yl4aFjqTdzMdo1T36KyUDjL03DPAr+jT5Z6Gud7r03e4c4okwGp1V8Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WmT236jBOwA/fuYSLa0rOJZcWw8h7h8u7cguCmzp0SQ=;
	b=Xf6cc7sjjYSIG5jQ/LHfAqN0I5f6yV4oHUbHCvuutwn1bVFYD1IPQIXBW1nbtUti5lhy
	 NoMvJfb26IqmlwqT3v6EzGjFj1zhupGbDdu0LV+js5seXyj9T7TL6rwXMJJF8wL+gBPvJ
	 4r9Ir74iVkvWN1fEM+7PXaz966mvxmqNUQMDxAKZvMaO2VjAd3sIoKKjfrWmtJi4NrQBw
	 gvz1i3v8jN7A2VhyMBbmvpWGDL59Qw5fZmL92ZQTVv1comkrNyW7nbBJP9WA3J7MPYGVH
	 FQzFQf5YFxK/qyCPK06VCUG9zjyPOZtWp0SIGo8Sy+0lCzY8gpp+uyRi9e3O7yMy3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bprjPN/7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73226606A684
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 03:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bprjPN/7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3B71F000DA;
	Fri, 18 Dec 2026 03:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797564528;
	bh=WmT236jBOwA/fuYSLa0rOJZcWw8h7h8u7cguCmzp0SQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bprjPN/7qyThD25xiy35Ls2fwDTUU1knMR+77jrcPyy4eBQhKQsKCSQnmr9LiJ2op
	 RH4tgIG/gxC+kDxc74lquh8Qf7ZeCiN/AkRr8PMlk4lA7q2EEB3tMX5Di0UvXx3ioj
	 SNMvEs9tJwjOju1qSOGL8pi+cMX0Wb8rShH5hQF1knprxrKmYibMDbPZ/wssWKo2ls
	 bAvTp2V7F7bcQQtNXtJL+Ox9/nv6rdjcfQUI6fnJUoYTK01X8cGbtWabZ/j8viQmtF
	 pF+ZDkRTUo09OsFMZcj7xMv/o7GC+x4DHBO0Z9OtZyUmi7NNeiWJl4FvaUY2V9HelE
	 BwplJC64mJBng==
Message-ID: <sashiko-outbox-276654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/23] perf/x86/intel/uncore: Assorted fixes and Lunar
 Lake cNCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218025839.6536-1-zide.chen@intel.com>
References: <20261218025839.6536-1-zide.chen@intel.com>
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
Date: Fri, 18 Dec 2026 03:28:47 +0000

Sashiko has finished reviewing this 23-patch series:

- Patches 1-12 and 14-23: no issues found.
- Patch 13 ("perf/x86/intel/uncore: Fix pci2phy_map for offline dies"):
  2 potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218025839.6536=
-1-zide.chen@intel.com
