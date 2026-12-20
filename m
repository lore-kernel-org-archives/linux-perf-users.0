Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789911;
	b=y17QR9l58ZLq99ui3HzYu1W/4mDrqJPIPlk24u3/OtudBuTg3xTqSMOY2ng8R6fjKxZI
	 dJ0nAdbUJFgke3WV7tzxop4NT1wn8nWyyhUD59iCsMU9EfWXdhzE+q9lgLhOSh6fmJ9AF
	 5ocgQh2UarSgHdYLfSFitYYQCxERWPQl8/CMBb9VwQS9ZKmUOZRR8YHxwIclMopviXLPR
	 i0UROH7xgg4fUKiWj3zDO6X1Hmx44lpE2D1DQRLeZlN80Ytf/HS7QNYoiiwGHTAi9WPSp
	 XndjB1FsWO9YvVUHmA7QsoL+zuCichpfizMPL/tkyVZVo4nSb9cLmykXiCmy5fsqFhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789911;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kx5PvizKnxDqem6bSnwR/UdCPy25k3HUvqmpom/dkpY=;
	b=K9UJutz3d6ifQoiCu9gZKlwxfxaHY9Uq/sigUn5Iop1yzKyTlzBnZQq7CfbmwQlZSc2/
	 NCva68TyOoTIYmP7LM9XUkA5zq5Qj+dp9GSpGw/NLGlhVP51wsF31K1lIMoHUkuZk+MQ4
	 EYaB3HeIWK2DNT+q0ATEaxun83+XOWAC4iP3LF3/dzp6LJVly+jWdmDB9GltMJGjhCIUZ
	 ibGpCnDcYbTQdJ+a0JLGi8415PrbyjSLpgrdPH8+dn2FQbdcAMO+EWEQmwDwpujNWEy+f
	 /HcfnT++eH3OP6vkAdtbG6LbI4Tvax6ZP+40sV7AB/BBjPScVVOv1SGv13wK+J9GLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxrTN+Uf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152C5606A31A;
	Sun, 20 Dec 2026 18:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxrTN+Uf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075961F000D9;
	Sun, 20 Dec 2026 18:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797789910;
	bh=kx5PvizKnxDqem6bSnwR/UdCPy25k3HUvqmpom/dkpY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZxrTN+Ufi4PB1YXP2donD+vu9iMgcHdDN+3JYyBWneFKGT6ExE+x4VWfH7O/btLqu
	 AG7nQFkN6N7m3KtVJZGtoG8Q2i0SX+Xe+r4AQeorycKWNLFhx/PPm3q7IFLgJnrXPp
	 TqIO5b5/32CDOR7jQZ+4dneckKaNOJm013RXDJHhgI44Aac8FgunxgfZ2P/63rrun5
	 4B1/R867yJt+zYzdcLk37OQ9gTZuOZwclnpYLZkS7gW8Gt2eLU8vFTrDuxOkJXScOo
	 kNMQCWaoJKODb/htJ+h/0c+RNB72cOb4hb+BOF0A/iH5HYw1Tb4akKvZlOPySrb/X7
	 p2CfePsbUUblg==
From: Namhyung Kim <namhyung@kernel.org>
To: linux-perf-users@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>, 
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261220023633.4103163-1-takano32@gmail.com>
References: <20261220023633.4103163-1-takano32@gmail.com>
Subject: Re: [PATCH v34 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Message-Id: <179778990889.2174901.12533383243627298839.b4-ty@b4>
Date: Sun, 20 Dec 2026 10:05:08 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sun, 20 Dec 2026 11:36:30 +0900, TAKANO Mitsuhiro wrote:
> perf stat: Refuse a group mixing tool and kernel events
> 
> A tool event such as user_time or duration_time has no event in the
> kernel: perf reads it itself.  hwmon reads a sysfs file and drm reads
> /proc/<pid>/fdinfo, so none of them is opened with perf_event_open().
> A strong group that mixes one of them with an event perf opens cannot
> be counted, but perf stat printed the events and left part of the group
> uncounted; it stays a refusal now.  A weak group (:W) that mixes them
> is split so the events are counted separately.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


