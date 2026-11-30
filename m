Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076679;
	b=1wR/OC6+qDUZvz0RP0kN9YrZgQIUDi1ml9Z3L73VZHP2WBkFkZ7IQ6iL3MlB8GnYTbSl
	 XWJ1iALuASLuci+SJ+gitSMfyZg5EhP0EBfz/9HLQQM0R4OUV3ac6adCSljvhzYXs9DVT
	 xBNUPVbq7zX78iXHCe9g4PaFE6XCyVuPiXgoNjZEIiX5o8iWADY2nosACoyKy1MvZBAhc
	 4P5YgDjbpPmFkVIhMTXypc/OohAFUrYUXQBDjk0aBmgcbn6ueP70026GdA6toldMWXS2s
	 E/EPZNmJNAl3gu1J0Vwydx0lpTiWfZRPM8HqW3m0Be0g8eteV2lXKMv3lljwvFRZuEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xto3eHfMf3reV3lUHDlPySwxGvKHcaDszpQ0MXT0xq8=;
	b=mFGGQUMv9KDJhrJ9cfoIo8nHCQnR59mNxGyLNseeJfBM+OlPCJCWC8vLn/hofn+ZerMU
	 DMRPMIvGrsHWduw8T+N06YpZRONrb9MGvETHhgnluxb0XBJ2Yg6BG5MMCimAqxBTfm9QP
	 2j5y6jQCAn242/PHWSm+iM3qx8m5IWJzMHXdXqRYJvyvjP/n8t7HR2re1H8EmyrFEQl5e
	 QlRNhzL+7ZrLfxyBOypaNxPE1837FsmyWwwL8jDjIcm6vIZ6VtfUviIUmSuzKgTCc/X1b
	 lhVIAH8sTNUiZ/K/I8ftbrl8CuKwyjZ+F1USAQ43nFzaVkBX5rfuVhT8KDHQrEPujkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjSpXuql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C70606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjSpXuql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C9F1F00896;
	Mon, 30 Nov 2026 22:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076679;
	bh=xto3eHfMf3reV3lUHDlPySwxGvKHcaDszpQ0MXT0xq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KjSpXuqlX3w+EEs/8IWXTZCApK4yfJdWy72Kn3MEcO7swPiYm6plq+9B9BqSSOzue
	 A0qTslVqV1MpbJqjxW2pOvoQziDRCYKr9XLQvQQaHa+vUgTImyLjolWjVKPGOMDRuN
	 DvQFMrfzYuSnhyKm22OfaGP7OHd5rFW7+u6XjrLy2KeMqyBjZ+DzMhzeLRMj5dA8Ii
	 Z0XHcDVkBW8PHleQlR7UiwYzZqSYBbGmCpArIWT7F05InjpCvs8FPNe6Jiyhfhz9vN
	 gzvwxIJRS0WANF5/ssS23oNeYwGEQGvvKIy7oBuosET+B8A20iFQ8Uk/XlNdlJvU8r
	 o/9emvnAnpi9Q==
Message-ID: <sashiko-outbox-242083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 0/5] perf symbol: Fix alias end fixup and optimize
 sorted array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130220437.4099852-1-irogers@google.com>
References: <20261130220437.4099852-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:11:19 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 5-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130220437.4099=
852-1-irogers@google.com
