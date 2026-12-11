Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999484;
	b=2PChy2wCSRVZX9KcuOZ0+JzXVkEOtzOwkFT1Md8x8+aQyq45FMV2GrewCy+b/xRk5hgF
	 xnK7R08eZ+JjWWnQ+MhGek6j66nNBoQyH0UPUa7qOiz2ERbfKs4undCz8Vhhkmw550n/E
	 wtfit+Lse/HzhZcDmb1z5nRw+8whSBNWGFIMMtHerMQ2FNA2Nn4OOq/IZHyNzKzmfisOh
	 9b9CBu0XAsZKfil76Qn/AYF80BlBf0VlcM5yjvB/L23qWbloL4M3GvuhUPzoitbHxSx+a
	 Gx0k6Ky5E4QlXtMKSyLAeunGlIvxVjg81bU0Z0vJgwuNKBleykArF7pNvtslo6dldEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DyEj/0ww0LlC4jzJkXuPdqZ3ZeyIa+iWs1Vvxb93j8g=;
	b=CNMehlFq5VUbZ6i/vqdtnFqGoGxK8FufjTXfaQAPXUcuf5nb94RAJqDzKC/tIsvB4COL
	 DZ+dWiVUONJ2kOcYyQoSGCT4/hA4WI0d9jKjOKAGWEwizMVouJ6kZ+qhNjQsuqsJ71vgN
	 LcE4a+3eg+5H0AcdMeULcUqq5VeAklt+A8HyWzqNp1QFQrFK8U5T2JdDHq+s4CvFGLOxG
	 Syzh74dFldi5c8zHcyuN2jaUpO9LWX/UcnrFc3WgKjORQCLTFQaj996od587Mvh7Uin9u
	 DuJM3pt+fLX8EVMpWv9I/FzhphhTF4ycB6lYsDQY9guWQGXgynrQGCIliROpCwblkIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqixWIzy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCDC606A32D
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 14:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqixWIzy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 144281F01563;
	Fri, 11 Dec 2026 14:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999484;
	bh=DyEj/0ww0LlC4jzJkXuPdqZ3ZeyIa+iWs1Vvxb93j8g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FqixWIzyq39t2L8t7ClqntjLCTJQyiaPR3OE/kL3hkG2KWrhs4sduPOvfFAUJ2qhx
	 LxFL6EWtEYP3ZHL8tVoLdz42TWS4bYSl1dsQy+YBLcijcexo7gzNYvakDyFb1bUFPy
	 QMiZFgQNteHWciLxAjt9jhWuHE+4QfU0OIBEIQIuaGGYi9l6z9CiIOaHDP8JSV/IV5
	 Hpa2y268Tnn61I8/FCbQWfNyaiEeZ5zZGWphFcygzmVuDfGvETNXJJXlcjadqH9gzt
	 zSSn7wnlPFaMVj6HiL+GJKx8Gf2Fl4L92M9JoqmWVBTkHpbBXvD3U6KKYagN9uWRZB
	 M8Rel1OWqIPbQ==
Message-ID: <sashiko-outbox-263692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] Clean up pagefault perf sw event & tracepoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nam Cao" <namcao@linutronix.de>, linux-perf-users@vger.kernel.org
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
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
Date: Fri, 11 Dec 2026 14:31:23 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ARM: Pass unmasked fault address to handle_mm_fault()"): 1
  potential issue (1 Low)
- Patch 4 ("mm: Generalize page fault trace points"): 4 potential issues
  (2 High, 1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796911662.gi=
t.namcao@linutronix.de
