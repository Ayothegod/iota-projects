import {
  Flex,
  Card,
  Text,
  TextField,
  Box,
  Heading,
  Tabs,
} from "@radix-ui/themes";
import { useWKTContract } from "../hooks/useWKTContract";
import Button from "./molecules/Button";
import { useState, useEffect } from "react";
import {
  FiKey,
  FiGift,
  FiAward,
  FiSettings,
  FiUsers,
  FiXCircle,
  FiCheckCircle,
} from "react-icons/fi";
import Tooltip from "./molecules/Tooltip";

export default function AdminPanel() {
  const {
    account,
    addCouponCode,
    removeCouponCode,
    setAutoBadgeConfig,
    mintBadge,
    checkIsAdmin,
    getAvailableCoupons,
  } = useWKTContract();
  const [isAdmin, setIsAdmin] = useState(false);
  const [couponCode, setCouponCode] = useState("");
  const [removeCode, setRemoveCode] = useState("");
  const [workshopId, setWorkshopId] = useState("");
  const [badgeUrl, setBadgeUrl] = useState("");
  const [mintRecipient, setMintRecipient] = useState("");
  const [mintWorkshopId, setMintWorkshopId] = useState("");
  const [mintUrl, setMintUrl] = useState("");
  const [coupons, setCoupons] = useState<string[]>([]);
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState("");