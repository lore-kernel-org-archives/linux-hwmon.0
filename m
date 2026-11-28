Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795897060;
	b=N7EAdtbfFHpLE50HQFlLr4FgsqV+WcgI8xj/BE9Zaf22wb3EgvtNtxATG/S/oxKZA01T
	 VMKCnaEpYH7/1MHUpTe0gtSSlMc5+5Jjhzv0iTopfjow470Cv5yceZ3d4Vak/oOUArKlZ
	 sSK9STwK2nUj9miUmI9PyxZXVwOWh6VfvCkk5BCWfmay2Zta/DwzRpzVPYTP7MRZuX+aZ
	 oY81u1EALP7Gq3cTFIg9BYUp6c9xu7gHR85JMJ6doFxdTPLES6NCy4OiVn/bvpVHifqhK
	 MvcP+Ei2IfitCQ3dRroh57b1imzjjxP/TqdW1jPQg3+Njv5UuzcTCcLmd381kp7P8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795897060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ocN6ASFXacklmheYZ3V/DhiqdQ9nMZoZc4pG3oJc+E0=;
	b=5KEcXitaK+AXLs872Pw3hW4hCVxZYc8ANz6yLg+Uaudq6i7W/pQX/xa+GN6egembBmER
	 JqXB6XYR5okllHrkq+NgO55HN4TfdToI1O1zAxJafw/MuC3ujXj2uJEzJKS86/JnZPNcY
	 wm90PZccCrUiSvafsWFSo7gyYmHtKVy3a1IG9N6qVmuHyVlfo98bTIFm3Hubim7y9JoGl
	 cgSq7YP3YuzVm4JIVAOJIkUVxGtr8hGP2LK010gAJ4gm8H3bA6FoPuX5872RoESrrNwIt
	 1uaZAlYqWsJLV8VVeMtnQ4T40aceLsI6D2p2ulq2D5ram0XeeXeAhxH4BmnQQnXlUgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FS8bIRrv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0592606A31C
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 20:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FS8bIRrv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F6B1F000C1;
	Sat, 28 Nov 2026 20:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795897060;
	bh=ocN6ASFXacklmheYZ3V/DhiqdQ9nMZoZc4pG3oJc+E0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FS8bIRrvPHQOJx8rpoLWom1QncfI7xO1yqn/g+70iaA3Q8tLwWew2QQBwP8+W6JPm
	 vWqTtvgdz6tOnbVzmrKAskrgMqfKvbhbuFiCO3oh/670zkmqsgPVuagP5RfJGAeEdS
	 jjr0C7z2mf7upBXJ2y/YMj64hIG9Hm6xrMZn5EI8u7PrbZfSrbxkQZtT6gsW5FIG+w
	 igkWDbFIr6pZ5qJ+dDpvBbP7KhuAv8VIsC3+ArutETCGU3Fh8YGENc+gbygOXE2itl
	 H2PcCctpNGFT/M93xkgikpalHINO0sYQiLTFA3o3n44JxRCZexXwJJdq68gefTMi6U
	 aZXKmLSDf+KpA==
Message-ID: <sashiko-outbox-239019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 0/3] hwmon: asus-ec-sensors: MAXIMUS XI HERO Fan
 Extension Card
Reply-To: sashiko-reviews@lists.linux.dev
To: "John den Heijer" <jdenheijer74@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261128200952.2935-1-jdenheijer74@gmail.com>
References: <20261128200952.2935-1-jdenheijer74@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 20:17:39 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128200952.2935=
-1-jdenheijer74@gmail.com
