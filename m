Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201808;
	b=2V9dKRDz9EpR0LXsBTUsTuF7mjsmsCuOzct2VQKkpPXbDRPhETA8hd3GnYcjBpk/b9kt
	 EE4+HMd80hrEoliDB4hewapCcN1QYRS8Eq7r6LFnMkIB0o2f0pesFsmepNgICvZ3R7qD8
	 vEUIsOqA4STzJXgsO4Fu48pwQqkYm3rsBfNTKyVLjA1vsODl/DPR7rxGvsJZyy0gGTG10
	 q6PkLUPdwZZ1Vv37CuUwp3p1896KAz1kmaIVVS7AwTje/wAFnWvyYFFTHwByqf1bJCnwA
	 8JhkPasaHGja61+SLu5esrZRvKttJ6jnylJEVD8D4aAISp+7xTWkVbU6nmCm05nhjhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wfeQA7JYgNR1jqcgYxF3GyR0HUvawey0KJ3XYfsLAno=;
	b=uEr5WMrR3SH2S0l88/KQ1Pv3syl0tC+3aDwQSqCllkwYHftoyRUt0XbnaxOHLLbVbgVG
	 3AexKyBG/cUtzpU8CGoa8RnwzWBvQXqzjcrGdJSCaPBL/vIYudwSW7dD9eT7RvfKURM16
	 X9bItvNvVvXjX4HGSTjPgUCcZWECKmAGHvHs3m3J7i1hnQGE5B/4UG3vEl0NbyeV5SmFb
	 2lkiK+7Ng87GPmFVGnZZ35kPKgHxelOpYaTyDlUyRQ/099IKU5RKiWV4LUv6hvIXKd8mi
	 cqshSJxtj9o04x9g5U8Yjzj3F9loyhajCtVuYbRDq3Emg4UxUAaJP16PBI9paE1i4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPwbHXjw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9A7606A332
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPwbHXjw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAA321F0089F;
	Wed,  2 Dec 2026 08:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201806;
	bh=wfeQA7JYgNR1jqcgYxF3GyR0HUvawey0KJ3XYfsLAno=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cPwbHXjwu52xXIvTNNn+ZkruFz1kL+pYKkNKBPS0ULOfjHGN+JYEJkudgZLAaj0na
	 6VhYtF5QjGGp20NAl3Ya23pJzV3/UucM/jg4UPpP3rgQqqZ/Dz2y4faCEhgXAPwCRc
	 EV6Jl7egF1hOTLHk0/dK/bDsxzdJ5ll/6qVR2pEEaUnjHteeOsoz+h51nPyTzZlFix
	 H14CT2QPWm52qVHY1gf+74n4i4XwwZndaWwFZFdNY5YXdoJRR+9zqUjhtUpSfVVwgp
	 VvjMpecoXzVX3lIv/F9cNfwz5PIN1vAUpL6N3wkxJO+L0ZX5WYfkIKbQ7oiKQap/o9
	 yRPXZnc/iRnKQ==
Message-ID: <sashiko-outbox-245237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Drop css refcount on
 perf_cgroup_ensure_storage() failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qing Wang" <wangqing7171@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202085312.3185133-1-wangqing7171@gmail.com>
References: <20261202085312.3185133-1-wangqing7171@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 08:56:46 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> From: wangqing <wangqing7171@gmail.com>
>=20
> perf_cgroup_connect() takes a css refcount with
> css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
> the function returns without dropping the refcount, so the css is
> never freed and the cgroup cannot be released after rmdir.
>=20
> Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage=
")
> Signed-off-by: wangqing <wangqing7171@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202085312.3185=
133-1-wangqing7171@gmail.com?part=3D1
