Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807196;
	b=JHR8n6E6BXB5Ob8zNG9Zbgk6KmmiL2DwtzrJEenzkvbzRCSR3yqmieLk8Gq4V5A2KkkZ
	 W3JWhM6nK/b17i/z0mLv2wZKDLrTTuXUi4Ox/YOZy3PxM0TcZWVQvfBi3TZM/3gN9pxFq
	 7eYSmK4lCeF10VGTrgbNU1bw0zZhXE33q8EvRwkRRadNN/ltDW16JklQBq3uHVI9KmR6f
	 2VH73WDNbG1zpDcUanfm1fF5x/0LXbrm99eyppqIThosSzG9RL9fmDdPBImtxs4Ym8qIH
	 UaymVI+jmklSxVgbISk6vjoBqbZMjtynDefl+GucdRV+w5XyKGjrVhssDln/0p26s1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mV/xzfrf1Y/QhtunR0drQvLDgYNHUP9s/RfmC/ebkVE=;
	b=UzZnyyvU9dcQdRh95vT1LSUYp1GcoZ3ihcH/BBioMbFiLmHnFc6LJJeawmksXu9Eagzm
	 947hnkhqJO4YcgpouI4qhY5qS/xPLzc9EKf1MIUuSKD6F3iATbGSPc7C7bJWv7oqHhFVS
	 Qi1CvqpUL/ECLtb1WQXr+kwAqKqswE3YMuEnO7yd3fqYBRbHnFaBUE8U7F54jNnl/+4nP
	 I+1hrNCLWtomnOafazL+3yFUeJNVz1d0c1MYhZYbDk+bvOKnAhm0yJixLFKectSOOFm2X
	 n9QikktPkhBYRCpRvAa79TE/gg+ZmSVf6Vla+5TStEboMMoXTMQlGRxFyhdw0Z+pAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bImWgKsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F85C606A31F
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 12:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bImWgKsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25EA41F000CA;
	Fri,  1 Jan 2027 12:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798807196;
	bh=mV/xzfrf1Y/QhtunR0drQvLDgYNHUP9s/RfmC/ebkVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bImWgKsH11xeXg18hj/Nla4r+HvEAUDgAZ2ap3JJ6++YGKUxYTZx5hYICWZL8JzkW
	 sZSyfDm3+vGeNsPJffgpsbOdwq03CPwytu5ZZL0KkeB/zmQMbwxiY4cL903SMzBLxU
	 1PPJCOVSQN3Evfn9oWPZbDF47O/4O+NPv45nnB6uBTEnRch1E/GIr8Mw3OOTIhRrBZ
	 KpcPTuCW+lgLlrr8h32lr+Ugfu4is88YeEoB8QtR/8P9Lqr8Op3cek1/0GqpIYww1L
	 xnVILAyfqtxKlprlZS1oKOqZ0Il7LMdFuREg3vnq4rypZDw0QRMQID4ph6Wa6ycc+W
	 XgGcWbkGvPH4Q==
Message-ID: <sashiko-outbox-294709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (ina3221) Fix update_interval writes with
 averaging enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20270101121558.953968-1-xqjun0315@gmail.com>
References: <20270101121558.953968-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 12:39:55 +0000

> With three channels enabled and samples set to 4, writing 2 to
> update_interval selects 140 us each for the bus and shunt conversions.
> The resulting interval is 840 us and reads back as 1 ms. The same
> request with samples set to 1 selects 332 us, giving 1992 us as
> expected.
>=20
> The INA3221 updates its output after each measurement. The averaging
> factor scales the difference between the new measurement and the
> previous output, not the time between updates (TI SBOS576C, sections
> 7.4.1 and 7.4.2.2).
>=20
> Stop dividing by the averaging factor when programming the conversion
> times, matching the existing readback calculation. Keep the conversion
> from milliseconds to microseconds and correct the documented formula.
>=20
> Made with an AI coding assistant, reviewed by the submitter.
>=20
> Fixes: 023912dbb80f ("hwmon: (ina3221) Add voltage conversion time settin=
gs")
> Link: https://lore.kernel.org/r/20221108050029.24576-1-nmalwade@nvidia.com
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101121558.9539=
68-1-xqjun0315@gmail.com?part=3D1
