Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863742;
	b=pTEf5x//ukT99GYevfIIGxel+tBqQaGeqL7pW1VIuhn56Vevf9K3Mek+BIpq7IEhRsvM
	 7phbIEtrfbbF/X4g3ywkyQVZCMN2B+IyBVWknxZgz/2BKq19rGiX8Ixpc/J6PQ+irPJhz
	 oXTtDXoDhJvtBw89OtbfLZyIptlBhKL67VfsSwOF1JTj0keT06isckrT+fpIi2Qm2iqZ3
	 SmS/7HCsq4EGKTu47OMymyTzjDXQZBYk+V2LblQe1NR2KNqmQ6XyK1po0bKQxMus1HdMb
	 Nou0iH9ern7a+TykgYCtLM2KFL2iFe+C+CPSwPW0EKiqMw/KaewiKkuchBnHvL1ADiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G1IYwHNGdcudlqPA/md7nDEJDV+ELI4fFF7dO5XXdzU=;
	b=qco0rv9WHsIaEhe/yhG0ZVf0nbf8VojxTaUpJqW+4LT9NnVnVaDvGaI3l2Lafs1e7fvB
	 rEC/B6vC1Eq8HzrowW9XG0nKpXXRsKP0ioA3r9Q9ZcHkHSx1/u5xLHMdInPeSmOE5fdbt
	 GiIW45PoBb0NLsLnjJnuRESBt9Ho2XQOyFRVhfLNrSNr26mEl21QFbz6Xngwef4zwLU14
	 xYlYx9UrJtCOXFSel8qRq61ehE6YgcYFIWpNUq9G9lHF5vy9blKiQQW/Yxi/3upErjF/v
	 nxoo1KDTAa/6UBJen1okcHuttlhIP6hIZ0FjDTaU2Z84Pz3p8aaTw2aAgIqLOsjVTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIyeeYzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D376E606A31A
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 00:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIyeeYzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6414B1F00A04;
	Thu, 10 Dec 2026 00:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863742;
	bh=G1IYwHNGdcudlqPA/md7nDEJDV+ELI4fFF7dO5XXdzU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bIyeeYzPNUyiwwu2QB1U11FncZoo5L9bORKvXrlhCh2n0M68Oy52uxt8lkstv3QzO
	 +CTvjUQzc6fZziwBE2IY4bECe8YOs+WKj6gYegHdS5V/J7IBoFXaO1u8DIf1zzzIEE
	 sOHb1PnDS135Jmlna94LvilMZ06i/4N1wYzdHgGQ9jCRYKHAZGRGDjhk5vXc4rwo7F
	 wX1LmMdlQ4DRy1bfO5ZUeFslU8tLQZ+Bx3ifyTeZHU8v7idcFCzM+vwA9Akg8sRHLi
	 jKhYq3af6NXyzRAIQK9oB93wlt1G/GFtz3z/aevwP5CzSRqa37ER/IpWvP3tZ/pzcm
	 dDlAL+mL2uomg==
Message-ID: <sashiko-outbox-259951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] hwmon: Add support for pmbus mpq8645 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261210004134.3463111-1-dghosh@juniper.net>
References: <20261210004134.3463111-1-dghosh@juniper.net>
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
Date: Thu, 10 Dec 2026 00:49:00 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210004134.3463=
111-1-dghosh@juniper.net
