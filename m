Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397203;
	b=mmGnYnNm/o/gB5swwakLOLfNGiJdTuTtuwPm1hVtSZw4ailBh3/xBUOdb1KityWO5xGO
	 ai+A6iOVyit5B8tyJUHTXs1XWBgMPWR4lsQdCGgW0sEa5GpjrSqe/1Eg6URC/E2FC6ZBs
	 FvaA8/D/DtIS6AlByMly3ZqCr5D4GHDdZrSiXPLLlB+Y6r1md7sr31r4jlKlaWOiXWcUv
	 6lslF9TNRgoOUczcEAgCc5uH9cny7KGmhrR997QIkyJBT7lNxhe0rHAeKFA+6VxXGnw4a
	 0B6VSXQbTHU1pRqWgTiXx7LU8fWMDRPNVNxhM+oQTRW0UHpqI++xyci68p3R6Zo/u4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IxjsGdx9yaKke/P8UTPJIoGHSUGjKbjq/ulgn2rdzIA=;
	b=deFQ1S2VoWsTum9p66AdQQEIGUr3HJLlTpzAgjJUjQdsvmqpYl5FDW0d5+N5Wpu53np2
	 8BNHwX7K3O4usz7Nd8tt924QgNPtDA/Yo4dsANMXbuIYjZPDJlV2SuuFINdrlqryYW3Ur
	 JatfnKiu2EY/Pr4wZa1ehqzGF1zw53Sjibo2CooN0SUqSVV+ZZoK/rNDEJ1qqQjBPusgp
	 Kh0szt7CTuUIJ4U8GBXhMQUxdBBhSxR1GmAbFa7mbcq1hfk8oIU5BEVrCazgKQbGU6+Ue
	 nPtpbmtDsYr2+QhnLQI71Lx8SZ5KviQiM/ezsDV8+TLtJtrCnGB9Qw49r+lzqMYJYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cS8W99l0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA911606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cS8W99l0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EF8E1F0156A;
	Wed, 16 Dec 2026 05:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397203;
	bh=IxjsGdx9yaKke/P8UTPJIoGHSUGjKbjq/ulgn2rdzIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cS8W99l0UUZhCQw5Ag+VYRAaNKxZW9L5GRA1at6wVWasHBPkaYsrWiIsPXcqUOI/9
	 zmtOLL67TeHu1Esu9LIlhXevzngHp2F/Gnz/S3W8OzuSVLyR9y35+fokBQEpjWlqi5
	 njqJB+E3ECM1J7tbZVOd7vZKhu2tEpug799vos0TjbCt/iQ7fkK4O77IM9Iel62YUI
	 bI6tbiLZq14RawOj/yRG5ZoIRvhe183hRXXyo7wx8+jeQUrD9LL1vDC0pvj5KSg8Xi
	 +P9WzPs36Ra+zWDacwb7Unm1R4rb+fGJEjZBWRbUovpLBLckBH1S1V+IMa8Ul5cvY1
	 +diOgXK1hgMng==
Message-ID: <sashiko-outbox-272122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] perf python: Add a script to open profiles in
 the Perfetto UI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216044632.519985-1-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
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
Date: Wed, 16 Dec 2026 05:00:02 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("perf python: Add perfetto script to open profiles in..."): 4
  potential issues (2 Medium, 2 Low)
- Patch 4 ("perf python: Compress the traces of the perfetto script"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044632.5199=
85-1-lalitmaganti@gmail.com
