Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139514;
	b=jAlxHvreoSPdTPiP4sKSnwhH8n/EJBJBFyrzDnE5vIACFUziS2RvLkyZpv+jfSFx557B
	 Y3Oj4B5XrBHTeymZkkWyWggp+j5amfr1kjt2CgZtUWhCN9iqloMTrdlb0Y7mFLernvswj
	 PgFLXE54kB2zy3wOVYSm/yYfcR+RAStJ3F3U6Gt8NqWW6Ym7mnHq2mTobKAFHhLPsxCZv
	 8/FIrPc9W7lJ/xYXbPFtNwR8DeNRfLTQjMexLoonh8iYQGPdLzIRM79uu5vzSoXLz6j5V
	 qZM8IYQR1u3oYFr+Q4w+gSJ7enhTM+1+xQhB8/cMy+/Lops2pNh22jGudKc89ikjqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L6gdhE7TLejr4U9UufOLEONnRQnybWphwLzpOp33Ggk=;
	b=vL9A/MTgUBq8vAohNhT65hUOyRZgFSA2l8QT+8dK3UMoINAFr2W5i3NXj9XBHQPfIvpl
	 eX7FOK+xk6xj0DVdIQWhnwnBlFyg3iMIBvp1EOnSM+IrJEBllhp5nKFxqbIcYarmSE7DT
	 nfPY8E9RCmkyj4hNmqC0YNQp3s3cMFTYEI9rVA4UK9qlgsgwJZKZMzkclumFvm4sYGP9Q
	 kGPs3EqHMJ019eDZbWioAMewHbJr2gGlI7WjLKD/boNnIiWkFrVpAfWOxzr5aCDXgB/SM
	 APWnMhiFRVshhbwTA/l2OWmboCrK89b4sqr1z5ioSuQXO1lVW596ke7JP65woB5fDpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZUyiWeg/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F68C606A31A;
	Thu, 24 Dec 2026 19:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUyiWeg/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61B621F000D9;
	Thu, 24 Dec 2026 19:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139513;
	bh=L6gdhE7TLejr4U9UufOLEONnRQnybWphwLzpOp33Ggk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZUyiWeg/7DPzJkkdjmVNDfEY5stT+OT8R+Xjm9oCZi71DAV6KPm9IPz6K8uPeUATc
	 gmUDM6LZAMTnKquZgywB7X6fTdSFPqt7SKdtth78F5ckWPxVpiwdS6q6hZd4YqYyh4
	 F6nz60Vmc0QyIgeo9513XKy/Y111J4pQjqWEra3VxGj+gFJF73EtSmfU1jpgDUnIvT
	 KMLYnW7ajjU4g7DF1cWpGgZst88vU6zELBnWTDz8ldPDE3Z1KzPiwwqw0sY/VLQiXz
	 xJc6JoXk1eokIlVwdPF52j27xx2ra1HXjvgdkHNkxiTck570b+YRjUVAPPoqzn/iWb
	 wTQwMg917xSZw==
Message-ID: <sashiko-outbox-287624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 19/33] MIPS: cacheinfo: Use the CPU passed to the
 cacheinfo callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-19-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-19-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:11:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MIPS: cacheinfo: Fixes tag cites ef462f3b64e9 instead of
  4b92d4add5f6
--

commit ba3c272413cc25d46450279cdb339fe57904a09d
Author: Florian Fainelli <f.fainelli@gmail.com>

> MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks
>
> init_cache_level() and populate_cache_leaves() use current_cpu_data
> to fill the cache information of the CPU passed to the callback.
> With DEBUG_PREEMPT on a uniprocessor MTX-1 the implicit call to
> smp_processor_id() warns because the online callback runs in a
> preemptible context.
>
> Index cpu_data with the same CPU number used by get_cpu_cacheinfo().
> This also makes the CPU whose cache attributes are read explicit.
>
> OpenAI Codex diagnosed the warnings on the MTX-1, prepared the fix
> and tested it on that board.
>
> Fixes: ef462f3b64e9 ("MIPS: Add cacheinfo support")
> Cc: Justin Chen <justin.chen@broadcom.com>
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

[Severity: Low]
Should the Fixes tag point to 4b92d4add5f6 ("drivers: base: cacheinfo:
Get rid of DEFINE_SMP_CALL_CACHE_FUNCTION()") instead of ef462f3b64e9
("MIPS: Add cacheinfo support")?

In ef462f3b64e9 ("MIPS: Add cacheinfo support"), the helpers were wrapped
in DEFINE_SMP_CALL_CACHE_FUNCTION(), which ran them via
smp_call_function_single() with local interrupts disabled, so
current_cpu_data could not trigger a DEBUG_PREEMPT warning.

Removing that wrapper in 4b92d4add5f6 ("drivers: base: cacheinfo: Get rid
of DEFINE_SMP_CALL_CACHE_FUNCTION()") exposed init_cache_level() and
populate_cache_leaves() directly to preemptible uniprocessor hotplug
context while leaving current_cpu_data in place.

  Fixes: 4b92d4add5f6 ("drivers: base: cacheinfo: Get rid of DEFINE_SMP_CAL=
L_CACHE_FUNCTION()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D19
