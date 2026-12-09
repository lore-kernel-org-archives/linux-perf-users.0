Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850331;
	b=5SGHaRYpgJGT2L7aqnpw4/yEHY6u0QMuVqNkTf6O8hccXZikkzrAYnNTg61+zPHu5lnq
	 Y0gb4dMYL/OHdOIjqbPD7x3lgwWdh/vk3Xz4/DVmKC1b6i5dxR7PtsRnJmJ6SPDI4a8q6
	 vKOe4RPVZs07Eqhjq/1swKGZLcbJv2l/NpnxjoPJoP80yNWp5jc277HFh6S7HgksUcxJN
	 AM6sJNlYp/uoOwo8f+zay4i5rK5bZRS45VKojHCSOOzhNILGVN2R5LiQqbSkkFurPExMK
	 xIwlq8P9IZFf1PzQkfBCnVtIOoDx3BgmhnGOqaKya1skzgkhMdYcPaxk2k4N7MNcooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H2j4oX644dnLg6uOluWvj4V8Zkb+3Qh92JSaAIWI9FA=;
	b=oX/c3q1n1VH/7rZXYR5R1ziGkDL/ekWMtLN1/qElJDfTReHTQFLx9ZvkPlWhQ/IwcDZY
	 EXGKlCHJCXs6vsGF/ohxSkXXNy3ctwHwmrIFc8+EeuWV8W5n1x7wOnbYLjlZI9mACkB+6
	 3NpPEqqEkvIWa+FFSObaApi0PsLa2tjOd6g1zimxD0v90X+Qhl69cjrZzyPcDMnk5PDQj
	 bW+xP9x7i+iOTvDmF5IDaosmN+JoOhQNRFEf6digVegfBGlRuPaOkFIhJFagtC2H4XJo2
	 GTh7ZySIgnAkNEyIMSSxb+zLt7T3pXnKozlEWBvY1vsg0Sm6eKT/BTnzoBKgTY8nCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iJxuOe/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853E3606A323
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 21:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJxuOe/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16FB21F00A04;
	Wed,  9 Dec 2026 21:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850331;
	bh=H2j4oX644dnLg6uOluWvj4V8Zkb+3Qh92JSaAIWI9FA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iJxuOe/4NG+BYLf+AUxeWYFSWPRoP/6UEu+K25L+Q0i7poC7sO68C+xsNimgiz+Ia
	 clb5WWUgFpbJBCLs0m4b9y5lq3VojOl882KgppZUCddWp6dqS0IKGoUlBqVcoMDMvj
	 XOGnZ3tVUA02fAehqCFbXtS961/nkGHDC/ZG+nZA9FNN08pcEZMhqmtUg/+yWpP95n
	 3LY2Xkn4KpnZ2Wv287wPdXDFWCBaUbLH6JgvQLNnayyVL+a1UDD0I9eGCCko9Fyqaj
	 kLi8gL9CIA0xbD2u2krQLT1PBxmnH1pqJ2DZPFmlhGOedRQ6G3xxajrW0UDIxxZ4WO
	 mMCSPqvMI/yGA==
Message-ID: <sashiko-outbox-259688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] perf: Manage single-CPU PMU affinity in perf
 core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haris Okanovic" <harisokn@amazon.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209204223.2830795-1-harisokn@amazon.com>
References: <20261209204223.2830795-1-harisokn@amazon.com>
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
Date: Wed, 09 Dec 2026 21:05:30 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("perf/core: Add PERF_PMU_SCOPE_DEVICE"): 3 potential issues
  (1 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209204223.2830=
795-1-harisokn@amazon.com
