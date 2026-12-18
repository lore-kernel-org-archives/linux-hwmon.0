Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591415;
	b=QPpMyjt/gmswyaGVcZxnVnKdJB4q0LCESYGcwal1QDjk0ikErPbDWMoKJFIZ5pNkzKk2
	 gnvzwzmpxqXSBdtg6eg/imvQeE/kjE+YBAYs15M3QN3QcG3ad2dkiKn+p74gBLhMxOhdd
	 ImPpIATb0Fup16+Qofqiai88VGngaQ1HRBKjG1CRX+VPKSDAx8ZFnW65fJBcsesIBOGdr
	 ZBFdUDdEp2JRJLj8dhfZKg+Gfh5BLSRIctWvMYMMHG3tT0cdvkoRH3szjOIGWQYzWH7Cd
	 gn7x1dyltDNQPSzKN9n3QlRc2ZVsHeiNB4yegJyKWi3xURCPhmbCkU6SswufXI1wUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=El4n1khOLLrzK8Y+EmKVjCtW33G7rNeuFBe+06k06ps=;
	b=OgQdiD2HvJTEFZuRpzrXyb7qlQYxlXXxApkpOZJiUPw8zsBwNNgt/SqWiBxdKJsp+x9A
	 HwArFSTtiljk68iT5kuh0r3WNZ8PmlryLeDNEK6vfgZwtcE5Zf2V4lmTqcHlIfL2DNJhc
	 iynOJYxVzDcT3Sbzvaab2ptJ/2CO6bfyz23fhI5XZulV7Cchjof6ZVFLcGpNb8No5pneE
	 eEEYPMbOBHOm5frLp/ujL+oHgbIrreGQ8ffszA9Ozn0TRcMKmmsDKi/ah57iDz2YCWeJP
	 75tu/yee0Rdu5bopHGV/EAYEEa6nLoltPtoqPvRf4PB2UiWktnNhWPlwwlYJcdLevNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVeASwUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8563A606A32E
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 10:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVeASwUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2F891F000D9;
	Fri, 18 Dec 2026 10:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591415;
	bh=El4n1khOLLrzK8Y+EmKVjCtW33G7rNeuFBe+06k06ps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IVeASwUX2+Tf+l0nTfwjJ5gQarG2kqqriE4/Dd9YHeb7XZDMlpsTyipudCj1NL4sx
	 nvyvmEFtNC6XQwp/DNZgU4TxA/gCzF7yEeVLiNp31wgSGkVt3wzdBzxOz/kbMtPGIx
	 JCWlF7jOEL4qeUHvT6Kug2IbswkirV7ZilHEVicemv4dmGbhV4B6akw9RUBCNOBXSn
	 TXMZYIfenU9Y19IpTFEseiGSvQaZ6wwRbDUn8gcPnpZvRLGD7vSg3eqSWPC4GeF/0W
	 O4c0H+L+/DtoIjb0fGHnCsp/9isOVlrKb++bvje/SRHFGvGND4LViWT5ttmJcypbW5
	 2aW/g1T8PolsQ==
Message-ID: <sashiko-outbox-277379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] regulator: Add Maxim MAX17135 E-paper PMIC
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michiel van Beers" <michielvanbeers@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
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
Date: Fri, 18 Dec 2026 10:56:54 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("regulator: dt-bindings: Add Maxim MAX17135"): 2 potential
  issues (2 Low)
- Patch 2 ("regulator: Add Maxim MAX17135 driver"): 1 potential issue (1
  Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-max17135-v=
3-0-812e15abee9d@gmail.com
