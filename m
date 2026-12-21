Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879529;
	b=YaNXr9B/A82LLVzvx9taZT/n0crsrf+r3YoanLwg2s7FrrN0hs3qKwdK0NGqkU8kYD0U
	 W5Vg92iihxRDwl9pcx++umtVA4SjE63kCTGV+Bsag+pDlK2QKhdz8gQicMMfGtXxi6ID5
	 3lHPutkUkUVUHv5HLzY6XovyljqhG/sDo094QNF4qXyX9E/vWCbshJoWbhafrHL307iBw
	 TiaHXVYy1x5zrHU6PD+VvmNTH9fotuDARyV7l9fP4Yv24v+HdN+OQoDOldl2at0W7G+wb
	 K04497t/VgnuPXgOhyc3GGubC57ObaIGO0gkjZ+tWs2ebCHQQXhl+BsuxmzPOAlzyQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nV0+Lfe56snJeaiUSApxt/NpOpFgDhWF4LZSW5gLK4A=;
	b=e8jA5KQb/6Nv7V52lQSR/L+lmh6lABXnsk3XeRZLTVWHwPjvcbQVpKnqsNC8xUdGgze0
	 4SjgJEtqtFYz6IaYKckJsC/V4keprRiGCraCqtxZFU7Ji/TPg8+NtkDM2ctfe6XqlpftY
	 nDr2IBwEDqK/Ckc8RfIcgKvLAhX4dq85SS0kJVycDUmak0dEfBCrnbprUdOYLK7TXpPyx
	 0BdPcuc41SPDcx7ROP5QHactUzC49owzsLiP9SYTDHIMQfLIkl1GCi741BGPQN1nrJhBm
	 h7/Y6af62RBbXNeVfsNXxH9KQI6lUoyYklDiGgHPlhg9rbLhfXkEs6K34waocvrRNAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixNVEEzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94797606AF3F
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 18:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixNVEEzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9A51F000D9;
	Mon, 21 Dec 2026 18:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879529;
	bh=nV0+Lfe56snJeaiUSApxt/NpOpFgDhWF4LZSW5gLK4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ixNVEEziH61kKl1bRYHIKIRFFYsZw391u6gOkY7qOepPcrGGRfucbyD9sOehuprHJ
	 SOUCkw4vJLJKkXum/iSFOBy65kXFK55iavhLRRv2GvScOC+s1rHDwh7hw4AZW7VCjP
	 Sw86fODLkp1cI/XrhZMPxTBc9xZtcE3THn5tMS65xmc+BZFo6WhurGrNFJlrcNsRIL
	 4L0oHX5/rzsObiZi1tRTR7Rkg3BBaBGFgzsLuZ0O2/e03PlumFqlocLC54s4qnpG1l
	 s0iHj7WYW+pXXZC218mek1ulz8YSU/u0Le+WdrLLPpW2zdzoV7m9iUHpKzqljePyGv
	 VE5MceZX3Qgzg==
Message-ID: <sashiko-outbox-282639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] hwmon: (asus_wmi_sensors) Reword BIOS
 upgrade advice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221171316.1184659-680-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-680-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:58:48 +0000

> From: Qian Xiao <heyheyco@gmail.com>
>=20
> [ Upstream commit 58d7d43e48044642d22c4c7afc4c5b99103dd684 ]
>=20
> The Known Issues section suggests that upgrading to a BIOS with WMI
> method version two or greater should rectify the problem. However, the
> driver refuses to bind when the BIOS reports a version below two, so
> every system using the driver already meets that condition and the
> advice does not help.
>=20
> Instead, suggest that upgrading to a more recent BIOS version might
> help. While at it, fix a typo in the preceding sentence.
>=20
> Link: https://lore.kernel.org/linux-hwmon/CAFGXJCm6ZWK0NsFhZ1_ycgYtTTT3nh=
qj9mose60t+Rrry1aPvw@mail.gmail.com/
> Suggested-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Qian Xiao <heyheyco@gmail.com>
> Link: https://patch.msgid.link/20261016163509.249020-1-heyheyco@gmail.com
> Signed-off-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-680-sashal@kernel.org?part=3D1
