Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887480;
	b=1nIldSQrVDZ0Sgjq9vm+Urfsok6Api0AmJPIaOOTERhsQ4DMvepp7MP+2swzOSPB/gFU
	 u9q1X9zLbuahi9cJYEruQxK+KtIJ2eoqNC6CoijIuAw7OnmzIrd7EsMyfrA8rUb6E0D7p
	 5uh6NR19i8UufrDaCdzKs0HcY9/HJF5W0pcvwhq3egutaG3OSxmvf3+jpBfSy7ibYbTX0
	 k5Oixk5G/wG13s5t049kozIwmo1hTCsQ1gc9PNHsCGOOOtsyYr6ELOfd875A4yyQWE2vB
	 gzxZHUwjSTBA4sBfYufc8Xj6bv/W6c8Bm9iLQ/xAgmUkQzD8j/NXyrk7rodKhTrX2DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0wdExz6qdxyQNCbe2tWyvbGanVHLgKL9+RJ5VFezusA=;
	b=eDBV30XBPbhSRtKl5o8bP58tilvkWNjdOvwDO5Omf7QjZ6a/VY7IDYjtDDVfDaU6i9+z
	 AVnXPBTrgnGR0zOTKh9wSOcU8GXI4MMkVtt3gFqIb714qH8aeLYr2q25T1YIo+47Q7N7X
	 m0E52CuF9zZkV990l14Yl/Y9GZ8VP/qKChcCcqJ+tG3vHUxO7IMZQMKrvD7ygDrYUIB0b
	 pwUkgqT7sB1u3VmfjCTmAImXDJzNPdJgWRKbgEFgRSGUY/9AUHWw16CxggswlmRoNmd9R
	 Bc8CFsIR88/SZjWpY3v4OI9N64ytriN9g5xo/2TK3CgleDm/OLH7vGfkznLXLl+SP/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0T6eeZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D7C606A323
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 07:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0T6eeZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E93E1F00936;
	Thu, 10 Dec 2026 07:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887480;
	bh=0wdExz6qdxyQNCbe2tWyvbGanVHLgKL9+RJ5VFezusA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J0T6eeZsg9FTKqzNtwoIOOd6Sy3L6abGpFzRllrjbijqTfKsWhmHcCB3RqwESYVkL
	 9CKUSH5Us/gpwoEIAH6VDvsHnwCrV8G+bzZJJqoFK1kW0s4yKkOKZTtJ3nwLzbN58O
	 d1zYRku+xznLfdyv9zZQzJ7d85+hXfOzxiIQiW++7bH9qf/jZuEWtEx9mFXhqsh/Xq
	 i92DE3WNO2xYWGM+C1lKTpbYk/WlxsZSLhsXH5xrVlTRvZcb7SsdlqgXd5Y2vVVaO6
	 z1kitauDajVNmWEwO6E8kG12dTlYRMPH8fNBkib2UAOJNXu2eiC+ALgR4/omfwk8Bl
	 CLDhXsOHCsTOQ==
Message-ID: <sashiko-outbox-260400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: (gpd-fan) Enable Duo board override and
 update documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia@uniontech.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
References: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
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
Date: Thu, 10 Dec 2026 07:24:39 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("hwmon: (gpd-fan) Allow forcing the Duo board quirk"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-gpd-v1-0-2=
99f1027eeec@uniontech.com
