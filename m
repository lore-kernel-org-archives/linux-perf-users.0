Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703536;
	b=OL2Izj7T7cwwTRvDgcC+Ygt77eUSoeEJ/Sn5Yc2wet3hIHPguWmb9MuM89kcRye+4rn2
	 a3iPbHnYU9O98GbZY44UyU2//TmjRZDAMt1sTJs3t8Mk5YJ0FS3vO1cPJQERkNnIYZuO+
	 VfAP2o4VxbOFG10tuLln6WzgHWiMsbMR8R8mHMgyNsbsVQJNOWYTaQYQlKoL5dC23qvEO
	 kpcBhbIfXnYTAQnKWFanMz8HZ/TT/XCr4iAPCrQROWbkWx/hZPhSldpPa8BEpyL+kvHDm
	 DO1XgaORhlMxyG6cHUa7dV/QyJsN1V6Rn27Ezn6vZjKH72HOwRqRLDbOxqaYJW1s7BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I5TZrCe7L4Y1MsupbcHZQpGQEznUBEN5aq6jTm3HbM4=;
	b=o5x6Bs5e2MRNnBWmHe029egRaQwnNDoN9wehhHx4DL+cTR7pXUJCepPX3WBtBm3KXCH8
	 R45oyn/A9Wv2hWZJoAr4FW+xk/zNXSbf1SpiphKiBWTbHi5fCTB6kUmV0Tz5AntygPtrl
	 ifQm1CqaUM3HMpCEeANEHG4ZosX92BDu7agAMXLaSJjD7Ndoi3ArJl7xfG284UmPyw6Gd
	 0zKjsYCVRKPtde/2WVR2VhU1mkhuGlJM9F5fxwqKHSuoMspTGzI1Nfs1w8K/D+9RMEMyl
	 EGcfPMo+mUfY7QabiPP0VRk4m8IJM1w63LkUl7C3TcJJqk5M5BZjRTsOSi1eBdmpIHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQGQ1rDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07372606A31F;
	Thu, 31 Dec 2026 07:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQGQ1rDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2C1E1F000DA;
	Thu, 31 Dec 2026 07:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703535;
	bh=I5TZrCe7L4Y1MsupbcHZQpGQEznUBEN5aq6jTm3HbM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hQGQ1rDGRMy/yJlbLX0hqM3Lcu/gWVMhtymSH6/c66HIfpM7hodVyRJZWMBmz7H22
	 j7NMjM3/oLa0bLUWtqCD/1rL/9OT9gx3SRaa7hA8Oo/of+xSausUsc+oktCRHNz/DL
	 i+9kP2Z1Dhy6JW72wsRzQwHwPEC78d1kLEiwuloLFIrsZCwm9wRiNt89wOdBkhbDQ9
	 zpKRJlfE9oSgAtcmWL+Ra0iMCyOVkhZLtFqkhfaez9/uZvtKI/052OJ9LdAc76lp5s
	 GW/CMML0OmS6Z+yePRVRj5+6RBO5cvkRiuIst0hywnJPWzPPShk7az4ltik1KIW6Zj
	 I5Ndjiuq+uLVw==
Message-ID: <sashiko-outbox-293691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/7] arm64/watchdog: close hardlockup detection and
 debuggability blind spots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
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
Date: Thu, 31 Dec 2026 07:52:15 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 4 and 7: no issues found.
- Patch 1 ("watchdog: add touch budget limit to detect touch_nmi..."): 1
  potential issue (1 Medium)
- Patch 2 ("arm64: paravirt: implement kvm_check_and_clear_guest..."):
  17 potential issues (16 Medium, 1 Low)
- Patch 3 ("watchdog: add WDOG_STOP_ON_PANIC support and wire up..."): 1
  potential issue (1 Medium)
- Patch 5 ("perf: arm_pmuv3: reserve cycle counter for kernel ha..."):
  13 potential issues (5 Medium, 8 Low)
- Patch 6 ("watchdog: add cross-CPU idle diagnostics and nohz_fu..."): 4
  potential issues (1 High, 1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1-3, 5,
and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073111.2236=
6-1-xiehongyu1@kylinos.cn
